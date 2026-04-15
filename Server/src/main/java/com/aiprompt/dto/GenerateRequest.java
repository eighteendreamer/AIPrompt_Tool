package com.aiprompt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import jakarta.validation.constraints.NotBlank;

/**
 * 提示词生成请求 DTO
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class GenerateRequest {

    /**
     * 项目名称
     */
    @NotBlank(message = "项目名称不能为空")
    private String projectName;

    /**
     * 项目功能描述
     */
    @NotBlank(message = "项目功能描述不能为空")
    private String projectDescription;

    /**
     * 选择的技术栈ID列表（逗号分隔）
     */
    @NotBlank(message = "技术栈不能为空")
    private String techStackIds;

    /**
     * 是否生成DDL
     */
    private Integer includeDdl;

    /**
     * 是否生成API文档
     */
    private Integer includeApiDoc;
}
