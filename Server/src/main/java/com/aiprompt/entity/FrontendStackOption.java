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
 * 前端技术栈选项表
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
@TableName("frontend_stack_option")
public class FrontendStackOption implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 选项ID
     */
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 技术栈ID
     */
    @TableField("stack_id")
    private Long stackId;

    /**
     * 选项类型
     */
    @TableField("option_type")
    private String optionType;

    /**
     * 选项名称
     */
    @TableField("option_name")
    private String optionName;

    /**
     * 选项值
     */
    @TableField("option_value")
    private String optionValue;

    /**
     * 适用框架范围
     */
    @TableField("framework_scope")
    private String frameworkScope;

    /**
     * 排序顺序
     */
    @TableField("sort_order")
    private Integer sortOrder;

    /**
     * 是否启用
     */
    @TableField("is_active")
    private Integer isActive;

    /**
     * 逻辑删除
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