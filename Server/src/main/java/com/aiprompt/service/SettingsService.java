package com.aiprompt.service;

import com.aiprompt.entity.UserSettings;

/**
 * 用户设置服务接口
 */
public interface SettingsService {

    /**
     * 获取用户设置
     *
     * @param userId 用户ID
     * @return 用户设置对象
     * @throws com.aiprompt.exception.BizException 用户设置不存在
     */
    UserSettings getUserSettings(Long userId);

    /**
     * 更新用户主题
     *
     * @param userId 用户ID
     * @param theme 主题（light/dark）
     * @return true 更新成功，false 更新失败
     */
    boolean updateTheme(Long userId, String theme);

    /**
     * 更新用户语言
     *
     * @param userId 用户ID
     * @param language 语言（zh-CN/en-US）
     * @return true 更新成功，false 更新失败
     */
    boolean updateLanguage(Long userId, String language);

    /**
     * 更新用户所有设置
     *
     * @param settings 用户设置对象
     * @return true 更新成功，false 更新失败
     */
    boolean updateSettings(UserSettings settings);

    /**
     * 创建用户默认设置
     * 在用户注册时调用
     *
     * @param userId 用户ID
     * @return 创建的设置对象
     */
    UserSettings createDefaultSettings(Long userId);
}
