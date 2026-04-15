package com.aiprompt.service;

import java.util.List;

/**
 * 版本服务接口
 * 负责管理技术栈版本信息和缓存
 */
public interface VersionService {

    /**
     * 获取技术栈的版本列表
     * 优先从缓存获取，如果缓存过期则调用 GitHub API 获取最新版本
     *
     * @param techStackId 技术栈ID
     * @return 版本列表，按最新版本优先排序
     * @throws com.aiprompt.exception.BizException 技术栈不存在
     */
    List<String> getTechStackVersions(Long techStackId);

    /**
     * 获取技术栈的最新版本号
     *
     * @param techStackId 技术栈ID
     * @return 最新版本号
     * @throws com.aiprompt.exception.BizException 技术栈不存在
     */
    String getLatestVersion(Long techStackId);

    /**
     * 更新版本缓存
     * 调用 GitHub API 获取最新版本并保存到缓存表
     *
     * @param techStackId 技术栈ID
     * @return 版本列表
     * @throws com.aiprompt.exception.BizException 技术栈不存在或 API 调用失败
     */
    List<String> refreshVersionCache(Long techStackId);

    /**
     * 清除所有过期的版本缓存
     *
     * @return 清除的缓存条数
     */
    int clearExpiredCache();

    /**
     * 检查缓存是否已过期
     *
     * @param techStackId 技术栈ID
     * @return true 缓存已过期，false 缓存有效
     */
    boolean isCacheExpired(Long techStackId);
}
