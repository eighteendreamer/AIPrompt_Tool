package com.aiprompt.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 生成完整提示词请求
 */
@Data
public class GenerateFullPromptRequest {

    /**
     * 基础提示词内容
     */
    @NotBlank(message = "提示词内容不能为空")
    private String promptContent;

    /**
     * 是否包含API文档
     */
    @NotNull(message = "是否包含API文档不能为空")
    private Boolean includeApiDoc;

    /**
     * 是否包含DDL
     */
    @NotNull(message = "是否包含DDL不能为空")
    private Boolean includeDdl;

    /**
     * 项目信息对象
     */
    @NotNull(message = "项目信息不能为空")
    private Object projectInfo;
}
