package com.aiprompt.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.aiprompt.dto.ApiResponse;
import com.aiprompt.dto.GenerateFullPromptRequest;
import com.aiprompt.dto.GenerateRequest;
import com.aiprompt.dto.GenerationHistoryResponse;
import com.aiprompt.entity.GenerationHistory;
import com.aiprompt.entity.TechStack;
import com.aiprompt.service.ConfigService;
import com.aiprompt.service.GenerationService;
import com.aiprompt.service.HistoryService;
import com.aiprompt.service.OperationLogService;
import com.aiprompt.service.TechStackService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 生成器控制器
 * 处理提示词、DDL、API文档生成相关接口
 */
@Slf4j
@RestController
@RequestMapping("/api/generator")
@RequiredArgsConstructor
@Validated
public class GeneratorController {

    private final GenerationService generationService;
    private final TechStackService techStackService;
    private final HistoryService historyService;
    private final OperationLogService operationLogService;
    private final ConfigService configService;

    /**
     * 生成项目内容
     *
     * @param request 生成请求
     * @return 生成历史记录（包含生成的内容）
     */
    @PostMapping("/generate")
    public ApiResponse<GenerationHistoryResponse> generate(@Valid @RequestBody GenerateRequest request,
                                                           HttpServletRequest httpRequest) {
        log.info("生成项目内容: projectName={}", request.getProjectName());

        try {
            // 获取当前登录用户ID
            Long userId = StpUtil.getLoginIdAsLong();

            // 调用生成服务
            GenerationHistory history = generationService.generate(request, userId);

            // 记录操作日志
            String ipAddress = getClientIpAddress(httpRequest);
            operationLogService.logOperation(userId, "generate", "generator",
                    "生成项目内容: " + request.getProjectName(), ipAddress);

            // 转换为响应对象
            GenerationHistoryResponse response = historyService.getHistoryDetail(history.getId(), userId);

            return ApiResponse.ok(response);
        } catch (Exception e) {
            log.error("生成项目内容失败: projectName={}, error={}", request.getProjectName(), e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 生成完整提示词
     *
     * @param request 生成完整提示词请求
     * @return 生成历史记录（包含完整提示词内容）
     */
    @PostMapping("/generate-full")
    public ApiResponse<GenerationHistoryResponse> generateFullPrompt(@Valid @RequestBody GenerateFullPromptRequest request,
                                                                      HttpServletRequest httpRequest) {
        log.info("生成完整提示词");

        try {
            // 获取当前登录用户ID
            Long userId = StpUtil.getLoginIdAsLong();

            // 调用生成服务
            GenerationHistory history = generationService.generateFullPrompt(request, userId);

            // 记录操作日志
            String ipAddress = getClientIpAddress(httpRequest);
            operationLogService.logOperation(userId, "generate_full", "generator",
                    "生成完整提示词", ipAddress);

            // 转换为响应对象
            GenerationHistoryResponse response = historyService.getHistoryDetail(history.getId(), userId);

            return ApiResponse.ok(response);
        } catch (Exception e) {
            log.error("生成完整提示词失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取所有可用的技术栈列表
     *
     * @return 技术栈列表
     */
    @GetMapping("/tech-stacks")
    public ApiResponse<List<TechStack>> getTechStacks() {
        log.info("获取技术栈列表");

        try {
            List<TechStack> techStacks = techStackService.getAllTechStacks();
            return ApiResponse.ok(techStacks);
        } catch (Exception e) {
            log.error("获取技术栈列表失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 根据分类获取技术栈列表
     *
     * @param category 技术栈分类（backend/frontend/database/other）
     * @return 技术栈列表
     */
    @GetMapping("/tech-stacks/category/{category}")
    public ApiResponse<List<TechStack>> getTechStacksByCategory(@PathVariable String category) {
        log.info("根据分类获取技术栈列表: category={}", category);

        try {
            List<TechStack> techStacks = techStackService.getTechStacksByCategory(category);
            return ApiResponse.ok(techStacks);
        } catch (Exception e) {
            log.error("根据分类获取技术栈列表失败: category={}, error={}", category, e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取后端技术栈配置
     *
     * @return 后端技术栈配置Map
     */
    @GetMapping("/backend-config")
    public ApiResponse<Map<String, Object>> getBackendConfig() {
        log.info("获取后端技术栈配置");

        try {
            Map<String, Object> config = configService.getBackendConfig();
            return ApiResponse.ok(config);
        } catch (Exception e) {
            log.error("获取后端技术栈配置失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取前端技术栈配置
     *
     * @return 前端技术栈配置Map
     */
    @GetMapping("/frontend-config")
    public ApiResponse<Map<String, Object>> getFrontendConfig() {
        log.info("获取前端技术栈配置");

        try {
            Map<String, Object> config = configService.getFrontendConfig();
            return ApiResponse.ok(config);
        } catch (Exception e) {
            log.error("获取前端技术栈配置失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取数据库配置
     *
     * @return 数据库配置Map
     */
    @GetMapping("/database-config")
    public ApiResponse<Map<String, Object>> getDatabaseConfig() {
        log.info("获取数据库配置");

        try {
            Map<String, Object> config = configService.getDatabaseConfig();
            return ApiResponse.ok(config);
        } catch (Exception e) {
            log.error("获取数据库配置失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取客户端 IP 地址
     */
    private String getClientIpAddress(HttpServletRequest request) {
        String[] headers = {"X-Forwarded-For", "Proxy-Client-IP", "WL-Proxy-Client-IP",
                            "HTTP_CLIENT_IP", "HTTP_X_FORWARDED_FOR", "X-Real-IP"};

        for (String header : headers) {
            String ip = request.getHeader(header);
            if (ip != null && !ip.isEmpty() && !"unknown".equalsIgnoreCase(ip)) {
                return ip.split(",")[0].trim();
            }
        }

        return request.getRemoteAddr();
    }
}
