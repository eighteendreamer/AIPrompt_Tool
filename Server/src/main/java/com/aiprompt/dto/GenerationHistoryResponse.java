package com.aiprompt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 生成历史响应 DTO
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class GenerationHistoryResponse {

    /**
     * 历史记录ID
     */
    private Long id;

    /**
     * 项目名称
     */
    private String projectName;

    /**
     * 项目功能描述
     */
    private String projectDescription;

    /**
     * 生成的提示词内容
     */
    private String promptContent;

    /**
     * 生成的DDL内容
     */
    private String ddlContent;

    /**
     * 生成的API文档内容
     */
    private String apiDocContent;

    /**
     * 生成状态
     */
    private String generationStatus;

    /**
     * 创建时间
     */
    private LocalDateTime createTime;
}
