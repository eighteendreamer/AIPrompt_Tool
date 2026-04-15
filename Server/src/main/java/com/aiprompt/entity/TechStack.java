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
 * 技术栈配置表
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
@TableName("tech_stack")
public class TechStack implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 技术栈ID
     */
    @TableId(value = "id", type = IdType.ASSIGN_ID)
    private Long id;

    /**
     * 技术栈名称
     */
    @TableField("name")
    private String name;

    /**
     * 分类：backend-后端，frontend-前端，database-数据库，other-其他
     */
    @TableField("category")
    private String category;

    /**
     * GitHub仓库地址（用于获取版本）
     */
    @TableField("github_repo")
    private String githubRepo;

    /**
     * 默认版本号
     */
    @TableField("default_version")
    private String defaultVersion;

    /**
     * 描述
     */
    @TableField("description")
    private String description;

    /**
     * 排序顺序
     */
    @TableField("sort_order")
    private Integer sortOrder;

    /**
     * 是否启用：0-禁用，1-启用
     */
    @TableField("is_active")
    private Integer isActive;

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
