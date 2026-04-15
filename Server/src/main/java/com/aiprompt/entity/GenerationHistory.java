package com.aiprompt.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 项目生成历史表
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
@TableName("generation_history")
public class GenerationHistory implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 历史记录ID
     */
    @TableId(value = "id", type = IdType.ASSIGN_ID)
    private Long id;

    /**
     * 用户ID
     */
    @TableField("user_id")
    private Long userId;

    /**
     * 项目名称
     */
    @TableField("project_name")
    private String projectName;

    /**
     * 项目功能描述
     */
    @TableField("project_description")
    private String projectDescription;

    /**
     * 选择的技术栈ID列表（逗号分隔）
     */
    @TableField("tech_stack_ids")
    private String techStackIds;

    /**
     * 技术栈详细信息（JSON格式）
     */
    @TableField("tech_stack_info")
    private String techStackInfo;

    /**
     * 是否生成DDL：0-否，1-是
     */
    @TableField("include_ddl")
    private Integer includeDdl;

    /**
     * 是否生成API文档：0-否，1-是
     */
    @TableField("include_api_doc")
    private Integer includeApiDoc;

    /**
     * 生成的提示词内容
     */
    @TableField("prompt_content")
    private String promptContent;

    /**
     * 生成的DDL内容
     */
    @TableField("ddl_content")
    private String ddlContent;

    /**
     * 生成的API文档内容
     */
    @TableField("api_doc_content")
    private String apiDocContent;

    /**
     * 生成状态：pending-待生成，processing-生成中，success-成功，failed-失败
     */
    @TableField("generation_status")
    private String generationStatus;

    /**
     * 错误信息
     */
    @TableField("error_message")
    private String errorMessage;

    /**
     * 逻辑删除：0-未删除，1-已删除
     */
    @TableField("is_deleted")
    private Integer isDeleted;

    /**
     * 创建时间
     */
    @TableField("create_time")
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    @TableField("update_time")
    private LocalDateTime updateTime;
}
