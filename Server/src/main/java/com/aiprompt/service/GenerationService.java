package com.aiprompt.service;

import com.aiprompt.dto.GenerateFullPromptRequest;
import com.aiprompt.dto.GenerateRequest;
import com.aiprompt.entity.GenerationHistory;

/**
 * 内容生成服务接口
 * 负责调用 AI 模型生成提示词、DDL 和 API 文档
 */
public interface GenerationService {

    /**
     * 生成项目内容（提示词、DDL、API 文档）
     *
     * @param request 生成请求
     * @param userId 用户ID
     * @return 生成历史记录（包含生成的内容）
     * @throws com.aiprompt.exception.BizException 生成失败
     */
    GenerationHistory generate(GenerateRequest request, Long userId);

    /**
     * 生成完整提示词（包含API文档和DDL）
     *
     * @param request 生成完整提示词请求
     * @param userId 用户ID
     * @return 生成历史记录（包含完整提示词内容）
     * @throws com.aiprompt.exception.BizException 生成失败
     */
    GenerationHistory generateFullPrompt(GenerateFullPromptRequest request, Long userId);

    /**
     * 仅生成提示词
     *
     * @param projectName 项目名称
     * @param projectDescription 项目描述
     * @param techStackIds 技术栈ID列表
     * @return 生成的提示词内容
     * @throws com.aiprompt.exception.BizException 生成失败
     */
    String generatePrompt(String projectName, String projectDescription, String techStackIds);

    /**
     * 仅生成 DDL
     *
     * @param projectName 项目名称
     * @param projectDescription 项目描述
     * @param techStackIds 技术栈ID列表
     * @return 生成的 DDL 内容
     * @throws com.aiprompt.exception.BizException 生成失败
     */
    String generateDDL(String projectName, String projectDescription, String techStackIds);

    /**
     * 仅生成 API 文档
     *
     * @param projectName 项目名称
     * @param projectDescription 项目描述
     * @param techStackIds 技术栈ID列表
     * @return 生成的 API 文档内容
     * @throws com.aiprompt.exception.BizException 生成失败
     */
    String generateApiDoc(String projectName, String projectDescription, String techStackIds);
}
