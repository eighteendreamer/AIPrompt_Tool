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
 * 版本缓存表
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
@TableName("version_cache")
public class VersionCache implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 缓存ID
     */
    @TableId(value = "id", type = IdType.ASSIGN_ID)
    private Long id;

    /**
     * 技术栈ID
     */
    @TableField("tech_stack_id")
    private Long techStackId;

    /**
     * GitHub仓库地址
     */
    @TableField("github_repo")
    private String githubRepo;

    /**
     * 版本列表（JSON格式）
     */
    @TableField("version_list")
    private String versionList;

    /**
     * 最新版本号
     */
    @TableField("latest_version")
    private String latestVersion;

    /**
     * 缓存时间
     */
    @TableField("cache_time")
    private LocalDateTime cacheTime;

    /**
     * 过期时间
     */
    @TableField("expire_time")
    private LocalDateTime expireTime;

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
