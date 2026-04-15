package com.aiprompt.service.impl;

import com.alibaba.fastjson2.JSON;
import com.alibaba.fastjson2.JSONObject;
import com.aiprompt.constants.Constants;
import com.aiprompt.dto.GenerateFullPromptRequest;
import com.aiprompt.dto.GenerateRequest;
import com.aiprompt.entity.AiModelConfig;
import com.aiprompt.entity.GenerationHistory;
import com.aiprompt.entity.TechStack;
import com.aiprompt.exception.BizException;
import com.aiprompt.mapper.AiModelConfigMapper;
import com.aiprompt.service.GenerationService;
import com.aiprompt.service.HistoryService;
import com.aiprompt.service.TechStackService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import okhttp3.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 内容生成服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class GenerationServiceImpl implements GenerationService {


    private final TechStackService techStackService;
    private final HistoryService historyService;
    private final AiModelConfigMapper aiModelConfigMapper;
    private final OkHttpClient okHttpClient;

    private static final MediaType JSON_MEDIA_TYPE = MediaType.get("application/json; charset=utf-8");

    @Override
    @Transactional(rollbackFor = Exception.class)
    public GenerationHistory generate(GenerateRequest request, Long userId) {
        log.info("开始生成项目内容: projectName={}, userId={}", request.getProjectName(), userId);

        // 1. 验证参数
        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        if (request.getProjectName() == null || request.getProjectName().isEmpty()) {
            throw new BizException("项目名称不能为空");
        }

        if (request.getProjectDescription() == null || request.getProjectDescription().isEmpty()) {
            throw new BizException("项目描述不能为空");
        }

        if (request.getTechStackIds() == null || request.getTechStackIds().isEmpty()) {
            throw new BizException("请至少选择一个技术栈");
        }

        // 2. 获取技术栈信息
        List<Long> techStackIdList = Arrays.stream(request.getTechStackIds().split(","))
                .map(Long::parseLong)
                .collect(Collectors.toList());

        List<TechStack> techStacks = techStackService.getTechStacksByIds(techStackIdList);
        String techStackInfo = JSON.toJSONString(techStacks);

        // 3. 创建生成历史记录（状态为 processing）
        GenerationHistory history = GenerationHistory.builder()
                .userId(userId)
                .projectName(request.getProjectName())
                .projectDescription(request.getProjectDescription())
                .techStackIds(request.getTechStackIds())
                .techStackInfo(techStackInfo)
                .includeDdl(Boolean.TRUE.equals(request.getIncludeDdl()) ? 1 : 0)
                .includeApiDoc(Boolean.TRUE.equals(request.getIncludeApiDoc()) ? 1 : 0)
                .generationStatus(Constants.STATUS_PROCESSING)
                .isDeleted(Constants.NOT_DELETED)
                .createTime(LocalDateTime.now())
                .updateTime(LocalDateTime.now())
                .build();

        history = historyService.createHistory(history);

        try {
            // 4. 生成提示词（必须）
            String promptContent = generatePrompt(
                    request.getProjectName(),
                    request.getProjectDescription(),
                    request.getTechStackIds()
            );
            history.setPromptContent(promptContent);

            // 5. 生成 DDL（可选）
            if (Boolean.TRUE.equals(request.getIncludeDdl())) {
                String ddlContent = generateDDL(
                        request.getProjectName(),
                        request.getProjectDescription(),
                        request.getTechStackIds()
                );
                history.setDdlContent(ddlContent);
            }

            // 6. 生成 API 文档（可选）
            if (Boolean.TRUE.equals(request.getIncludeApiDoc())) {
                String apiDocContent = generateApiDoc(
                        request.getProjectName(),
                        request.getProjectDescription(),
                        request.getTechStackIds()
                );
                history.setApiDocContent(apiDocContent);
            }

            // 7. 更新历史记录状态为 success
            history.setGenerationStatus(Constants.STATUS_SUCCESS);
            history.setUpdateTime(LocalDateTime.now());
            historyService.updateHistory(history);

            log.info("生成项目内容成功: projectName={}, historyId={}", request.getProjectName(), history.getId());

        } catch (Exception e) {
            log.error("生成项目内容失败: projectName={}, error={}", request.getProjectName(), e.getMessage(), e);

            // 更新历史记录状态为 failed
            history.setGenerationStatus(Constants.STATUS_FAILED);
            history.setErrorMessage(e.getMessage());
            history.setUpdateTime(LocalDateTime.now());
            historyService.updateHistory(history);

            throw new BizException("生成失败: " + e.getMessage());
        }

        return history;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public GenerationHistory generateFullPrompt(GenerateFullPromptRequest request, Long userId) {
        log.info("生成完整提示词: userId={}", userId);

        // 1. 验证参数
        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        if (request.getPromptContent() == null || request.getPromptContent().isEmpty()) {
            throw new BizException("提示词内容不能为空");
        }

        // 2. 从projectInfo中提取项目信息
        log.info("收到的 projectInfo 原始对象: {}", request.getProjectInfo());
        String projectInfoJson = JSON.toJSONString(request.getProjectInfo());
        log.info("转换后的 projectInfo JSON: {}", projectInfoJson);
        JSONObject projectInfo = JSON.parseObject(projectInfoJson);

        // 从嵌套结构中提取信息
        String projectDescription = projectInfo.getString("globalDesc");
        JSONObject backend = projectInfo.getJSONObject("backend");
        JSONObject frontend = projectInfo.getJSONObject("frontend");
        JSONObject database = projectInfo.getJSONObject("database");

        // 项目名称优先使用后端项目名
        String projectName = backend != null ? backend.getString("projName") : null;
        if (projectName == null || projectName.isEmpty()) {
            // 如果后端项目名为空，尝试使用前端项目名
            projectName = frontend != null ? frontend.getString("projName") : null;
        }

        log.info("提取的字段 - projectName: {}, projectDescription: {}", projectName, projectDescription);

        if (projectName == null || projectName.isEmpty()) {
            throw new BizException("项目名称不能为空");
        }

        // 构建技术栈描述（用于保存到数据库）
        StringBuilder techStackDesc = new StringBuilder();
        if (backend != null) {
            techStackDesc.append("后端: ")
                    .append(backend.getString("lang")).append(" + ")
                    .append(backend.getString("framework"));
        }
        if (frontend != null) {
            if (techStackDesc.length() > 0) techStackDesc.append("; ");
            techStackDesc.append("前端: ")
                    .append(frontend.getString("framework"));
        }
        if (database != null) {
            if (techStackDesc.length() > 0) techStackDesc.append("; ");
            techStackDesc.append("数据库: ")
                    .append(database.getString("dbType")).append(" ")
                    .append(database.getString("version"));
        }
        String techStackIds = techStackDesc.toString();

        // 3. 创建生成历史记录
        GenerationHistory history = GenerationHistory.builder()
                .userId(userId)
                .projectName(projectName)
                .projectDescription(projectDescription)
                .techStackIds(techStackIds)
                .promptContent(request.getPromptContent())
                .includeDdl(Boolean.TRUE.equals(request.getIncludeDdl()) ? 1 : 0)
                .includeApiDoc(Boolean.TRUE.equals(request.getIncludeApiDoc()) ? 1 : 0)
                .generationStatus(Constants.STATUS_PROCESSING)
                .isDeleted(Constants.NOT_DELETED)
                .createTime(LocalDateTime.now())
                .updateTime(LocalDateTime.now())
                .build();

        history = historyService.createHistory(history);

        try {
            // 4. 使用 AI 优化前端传来的提示词
            log.info("开始使用 AI 优化提示词");
            String optimizedPrompt = optimizePromptWithAI(request.getPromptContent(), projectName, projectDescription);
            log.info("AI 优化提示词完成，长度: {}", optimizedPrompt.length());

            // 5. 构建完整提示词内容
            StringBuilder fullPrompt = new StringBuilder();
            fullPrompt.append(optimizedPrompt);

            // 6. 如果需要包含DDL，生成并追加
            if (Boolean.TRUE.equals(request.getIncludeDdl())) {
                log.info("开始生成 DDL");
                String ddlContent = generateDDL(projectName, projectDescription, techStackIds);
                history.setDdlContent(ddlContent);

                fullPrompt.append("\n\n## 数据库DDL\n\n");
                fullPrompt.append(ddlContent);
            }

            // 7. 如果需要包含API文档，生成并追加
            if (Boolean.TRUE.equals(request.getIncludeApiDoc())) {
                log.info("开始生成 API 文档");
                String apiDocContent = generateApiDoc(projectName, projectDescription, techStackIds);
                history.setApiDocContent(apiDocContent);

                fullPrompt.append("\n\n## API接口文档\n\n");
                fullPrompt.append(apiDocContent);
            }

            // 8. 设置完整提示词内容（优化后的提示词）
            String fullPromptContent = fullPrompt.toString();
            history.setPromptContent(optimizedPrompt); // 保存优化后的基础提示词

            // 9. 更新历史记录状态为 success
            history.setGenerationStatus(Constants.STATUS_SUCCESS);
            history.setUpdateTime(LocalDateTime.now());
            historyService.updateHistory(history);

            log.info("生成完整提示词成功: projectName={}, historyId={}", projectName, history.getId());

        } catch (Exception e) {
            log.error("生成完整提示词失败: projectName={}, error={}", projectName, e.getMessage(), e);

            // 更新历史记录状态为 failed
            history.setGenerationStatus(Constants.STATUS_FAILED);
            history.setErrorMessage(e.getMessage());
            history.setUpdateTime(LocalDateTime.now());
            historyService.updateHistory(history);

            throw new BizException("生成失败: " + e.getMessage());
        }

        return history;
    }

    @Override
    public String generatePrompt(String projectName, String projectDescription, String techStackIds) {
        log.info("生成提示词: projectName={}", projectName);

        // 获取技术栈信息
        List<Long> techStackIdList = Arrays.stream(techStackIds.split(","))
                .map(Long::parseLong)
                .collect(Collectors.toList());

        List<TechStack> techStacks = techStackService.getTechStacksByIds(techStackIdList);

        // 构建技术栈描述
        String techStackDesc = techStacks.stream()
                .map(ts -> ts.getName() + " " + (ts.getDefaultVersion() != null ? ts.getDefaultVersion() : ""))
                .collect(Collectors.joining(", "));

        // 构建 AI 提示词模板
        String promptTemplate = String.format(
                "请为以下项目生成完整的 Cursor IDE 项目提示词（Markdown 格式）：\n\n" +
                        "项目名称：%s\n" +
                        "项目功能：%s\n" +
                        "技术栈：%s\n\n" +
                        "要求：\n" +
                        "1. 详细描述项目的架构设计\n" +
                        "2. 列出所有主要功能模块\n" +
                        "3. 说明技术选型理由\n" +
                        "4. 包含开发规范和最佳实践\n" +
                        "5. 使用 Markdown 格式，结构清晰\n" +
                        "6. 适合作为 Cursor IDE 的项目系统提示词",
                projectName,
                projectDescription,
                techStackDesc
        );

        // 调用 AI 模型
        return callAiModel(promptTemplate);
    }

    @Override
    public String generateDDL(String projectName, String projectDescription, String techStackIds) {
        log.info("生成 DDL: projectName={}", projectName);

        // techStackIds 现在是技术栈描述字符串，直接使用
        String techStackDesc = techStackIds;

        // 构建 AI 提示词模板
        String promptTemplate = String.format(
                "请为以下项目生成 MySQL 8.0+ 数据库 DDL（SQL 脚本）：\n\n" +
                        "项目名称：%s\n" +
                        "项目功能：%s\n" +
                        "技术栈：%s\n\n" +
                        "要求：\n" +
                        "1. 使用 MySQL 8.0+ 语法\n" +
                        "2. 字符集使用 utf8mb4\n" +
                        "3. 所有表必须包含 id、create_time、update_time、is_deleted 字段\n" +
                        "4. 主键使用 BIGINT UNSIGNED AUTO_INCREMENT\n" +
                        "5. 为每个表添加注释\n" +
                        "6. 为常用查询字段添加索引\n" +
                        "7. 支持逻辑删除（is_deleted字段）\n" +
                        "8. 只返回 SQL 代码，不要其他说明文字",
                projectName,
                projectDescription,
                techStackDesc
        );

        // 调用 AI 模型
        return callAiModel(promptTemplate);
    }

    @Override
    public String generateApiDoc(String projectName, String projectDescription, String techStackIds) {
        log.info("生成 API 文档: projectName={}", projectName);

        // techStackIds 现在是技术栈描述字符串，直接使用
        String techStackDesc = techStackIds;

        // 构建 AI 提示词模板
        String promptTemplate = String.format(
                "请为以下项目生成 RESTful API 文档（Markdown 格式）：\n\n" +
                        "项目名称：%s\n" +
                        "项目功能：%s\n" +
                        "技术栈：%s\n\n" +
                        "要求：\n" +
                        "1. 遵循 RESTful API 设计规范\n" +
                        "2. 包含所有主要功能的 API 端点\n" +
                        "3. 每个 API 包含：请求方法、路径、参数、响应示例\n" +
                        "4. 统一的响应格式（包含 code、message、data）\n" +
                        "5. 包含错误码说明\n" +
                        "6. 使用 Markdown 格式，结构清晰\n" +
                        "7. 包含认证说明（使用 Token）",
                projectName,
                projectDescription,
                techStackDesc
        );

        // 调用 AI 模型
        return callAiModel(promptTemplate);
    }

    /**
     * 使用 AI 优化提示词
     * 将前端传来的基础提示词（包含模板和配置信息）进行 AI 优化，生成更专业、更完善的项目提示词
     */
    private String optimizePromptWithAI(String basePrompt, String projectName, String projectDescription) {
        log.info("使用 AI 优化提示词: projectName={}, basePrompt length={}", projectName, basePrompt.length());

        // 构建优化提示词的 AI 模板
        String optimizationTemplate = String.format(
                "你是一个专业的软件架构师和技术文档专家。请根据以下基础提示词，生成一个更完善、更专业的 Cursor IDE 项目提示词。\n\n" +
                        "项目名称：%s\n" +
                        "项目功能：%s\n\n" +
                        "基础提示词：\n%s\n\n" +
                        "优化要求：\n" +
                        "1. 保留基础提示词中的所有技术栈配置信息\n" +
                        "2. 扩展项目架构设计，包括分层架构、模块划分、设计模式等\n" +
                        "3. 详细说明各技术栈的使用场景和最佳实践\n" +
                        "4. 添加代码规范、命名规范、注释规范\n" +
                        "5. 包含常见功能模块的实现指导（如用户认证、权限管理、数据验证等）\n" +
                        "6. 添加项目开发流程和部署指南\n" +
                        "7. 使用清晰的 Markdown 格式，包含目录结构\n" +
                        "8. 语言专业、简洁，适合作为 Cursor IDE 的系统提示词\n" +
                        "9. 确保生成的提示词可以直接用于指导 AI 进行项目开发\n\n" +
                        "请直接输出优化后的完整提示词，不要包含任何解释性文字。",
                projectName,
                projectDescription,
                basePrompt
        );

        // 调用 AI 模型
        return callAiModel(optimizationTemplate);
    }

    /**
     * 调用 AI 模型生成内容
     */
    private String callAiModel(String prompt) {
        log.info("调用 AI 模型: prompt length={}", prompt.length());

        // 1. 获取 AI 模型配置
        AiModelConfig modelConfig = getActiveModelConfig();

        // 2. 构建请求体 - 使用 chat completions 格式
        JSONObject requestBody = new JSONObject();
        requestBody.put("model", modelConfig.getModelName());

        // 构建 messages 数组
        JSONObject message = new JSONObject();
        message.put("role", "user");
        message.put("content", prompt);
        requestBody.put("messages", new Object[]{message});

        requestBody.put("max_tokens", modelConfig.getMaxTokens());
        requestBody.put("temperature", modelConfig.getTemperature());
        requestBody.put("top_p", modelConfig.getTopP());
        requestBody.put("stream", false);

        log.info("请求 AI 模型: url={}, model={}", modelConfig.getBaseUrl() + "/v1/chat/completions", modelConfig.getModelName());

        // 3. 构建 HTTP 请求
        RequestBody body = RequestBody.create(requestBody.toJSONString(), JSON_MEDIA_TYPE);

        Request request = new Request.Builder()
                .url(modelConfig.getBaseUrl() + "/v1/chat/completions")
                .header("Authorization", "Bearer " + modelConfig.getApiKey())
                .header("Content-Type", "application/json")
                .post(body)
                .build();

        // 4. 发送请求并解析响应
        try (Response response = okHttpClient.newCall(request).execute()) {
            if (!response.isSuccessful()) {
                String errorBody = response.body() != null ? response.body().string() : "未知错误";
                log.error("AI 模型调用失败: code={}, url={}, error={}", response.code(), request.url(), errorBody);
                throw new BizException("AI 模型调用失败: " + response.code());
            }

            String responseBody = response.body().string();
            log.info("AI 模型响应: length={}", responseBody.length());
            JSONObject jsonResponse = JSON.parseObject(responseBody);

            // 5. 提取生成的内容 - 支持 chat completions 格式
            String generatedText = null;

            // 尝试从 choices 数组中提取
            if (jsonResponse.containsKey("choices")) {
                JSONObject choice = jsonResponse.getJSONArray("choices").getJSONObject(0);

                // 尝试从 message.content 提取（chat completions 格式）
                if (choice.containsKey("message")) {
                    generatedText = choice.getJSONObject("message").getString("content");
                }
                // 尝试从 text 提取（completions 格式）
                else if (choice.containsKey("text")) {
                    generatedText = choice.getString("text");
                }
            }
            // 尝试直接从 text 提取
            else if (jsonResponse.containsKey("text")) {
                generatedText = jsonResponse.getString("text");
            }

            if (generatedText == null || generatedText.isEmpty()) {
                log.error("AI 模型返回内容为空，响应: {}", responseBody);
                throw new BizException("AI 模型返回内容为空");
            }

            log.info("AI 模型调用成功: generated length={}", generatedText.length());
            return generatedText;

        } catch (IOException e) {
            log.error("AI 模型调用失败: error={}", e.getMessage(), e);
            throw new BizException("AI 模型调用失败: " + e.getMessage());
        }
    }

    /**
     * 获取当前激活的 AI 模型配置
     */
    private AiModelConfig getActiveModelConfig() {
        LambdaQueryWrapper<AiModelConfig> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(AiModelConfig::getIsActive, Constants.ACTIVE)
                .eq(AiModelConfig::getIsDeleted, Constants.NOT_DELETED)
                .last("LIMIT 1");

        AiModelConfig config = aiModelConfigMapper.selectOne(wrapper);

        if (config == null) {
            log.error("未找到可用的 AI 模型配置");
            throw new BizException("系统配置错误：未找到可用的 AI 模型");
        }

        return config;
    }
}
