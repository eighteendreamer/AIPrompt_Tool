package com.aiprompt.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.aiprompt.constants.Constants;
import com.aiprompt.entity.UserSettings;
import com.aiprompt.exception.BizException;
import com.aiprompt.mapper.UserSettingsMapper;
import com.aiprompt.service.SettingsService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

/**
 * 用户设置服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class SettingsServiceImpl implements SettingsService {

    private final UserSettingsMapper userSettingsMapper;

    @Override
    public UserSettings getUserSettings(Long userId) {
        log.info("获取用户设置: userId={}", userId);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        LambdaQueryWrapper<UserSettings> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserSettings::getUserId, userId)
                .eq(UserSettings::getIsDeleted, Constants.NOT_DELETED);

        UserSettings settings = userSettingsMapper.selectOne(wrapper);

        if (settings == null) {
            log.warn("用户设置不存在: userId={}", userId);
            throw new BizException("用户设置不存在");
        }

        log.info("获取用户设置成功: userId={}", userId);
        return settings;
    }

    @Override
    public boolean updateTheme(Long userId, String theme) {
        log.info("更新用户主题: userId={}, theme={}", userId, theme);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        if (theme == null || theme.isEmpty()) {
            throw new BizException("主题不能为空");
        }

        // 验证主题是否合法
        if (!Constants.THEME_LIGHT.equals(theme) && !Constants.THEME_DARK.equals(theme)) {
            throw new BizException("非法的主题值");
        }

        UserSettings settings = getUserSettings(userId);
        settings.setTheme(theme);
        settings.setUpdateTime(LocalDateTime.now());

        int rows = userSettingsMapper.updateById(settings);

        if (rows > 0) {
            log.info("更新用户主题成功: userId={}", userId);
        } else {
            log.warn("更新用户主题失败: userId={}", userId);
        }

        return rows > 0;
    }

    @Override
    public boolean updateLanguage(Long userId, String language) {
        log.info("更新用户语言: userId={}, language={}", userId, language);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        if (language == null || language.isEmpty()) {
            throw new BizException("语言不能为空");
        }

        UserSettings settings = getUserSettings(userId);
        settings.setLanguage(language);
        settings.setUpdateTime(LocalDateTime.now());

        int rows = userSettingsMapper.updateById(settings);

        if (rows > 0) {
            log.info("更新用户语言成功: userId={}", userId);
        } else {
            log.warn("更新用户语言失败: userId={}", userId);
        }

        return rows > 0;
    }

    @Override
    public boolean updateSettings(UserSettings settings) {
        log.info("更新用户设置: userId={}", settings.getUserId());

        if (settings == null || settings.getUserId() == null || settings.getUserId() <= 0) {
            throw new BizException("用户ID无效");
        }

        settings.setUpdateTime(LocalDateTime.now());

        int rows = userSettingsMapper.updateById(settings);

        if (rows > 0) {
            log.info("更新用户设置成功: userId={}", settings.getUserId());
        } else {
            log.warn("更新用户设置失败: userId={}", settings.getUserId());
        }

        return rows > 0;
    }

    @Override
    public UserSettings createDefaultSettings(Long userId) {
        log.info("创建用户默认设置: userId={}", userId);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        LocalDateTime now = LocalDateTime.now();

        UserSettings settings = UserSettings.builder()
                .userId(userId)
                .theme(Constants.THEME_LIGHT)
                .language(Constants.LANGUAGE_ZH_CN)
                .isDeleted(Constants.NOT_DELETED)
                .createTime(now)
                .updateTime(now)
                .build();

        int rows = userSettingsMapper.insert(settings);

        if (rows <= 0) {
            log.error("创建用户默认设置失败: userId={}", userId);
            throw new BizException("创建用户默认设置失败");
        }

        log.info("创建用户默认设置成功: userId={}", userId);
        return settings;
    }
}
