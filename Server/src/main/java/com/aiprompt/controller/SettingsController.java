package com.aiprompt.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.aiprompt.dto.ApiResponse;
import com.aiprompt.entity.UserSettings;
import com.aiprompt.service.SettingsService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

/**
 * 用户设置控制器
 * 处理用户设置相关接口
 */
@Slf4j
@RestController
@RequestMapping("/api/settings")
@RequiredArgsConstructor
@Validated
public class SettingsController {

    private final SettingsService settingsService;

    /**
     * 获取用户设置
     *
     * @return 用户设置信息
     */
    @GetMapping
    public ApiResponse<UserSettings> getSettings() {
        log.info("获取用户设置");

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            UserSettings settings = settingsService.getUserSettings(userId);

            return ApiResponse.ok(settings);
        } catch (Exception e) {
            log.error("获取用户设置失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 更新用户主题
     *
     * @param theme 主题（light/dark）
     * @return 更新结果
     */
    @PutMapping("/theme")
    public ApiResponse<Void> updateTheme(@RequestParam String theme) {
        log.info("更新用户主题: theme={}", theme);

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            boolean success = settingsService.updateTheme(userId, theme);

            if (!success) {
                return ApiResponse.fail("主题更新失败");
            }

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("更新用户主题失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 更新用户语言
     *
     * @param language 语言（zh-CN/en-US）
     * @return 更新结果
     */
    @PutMapping("/language")
    public ApiResponse<Void> updateLanguage(@RequestParam String language) {
        log.info("更新用户语言: language={}", language);

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            boolean success = settingsService.updateLanguage(userId, language);

            if (!success) {
                return ApiResponse.fail("语言更新失败");
            }

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("更新用户语言失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }
}
