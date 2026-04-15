package com.aiprompt.controller;

import com.aiprompt.dto.ApiResponse;
import com.aiprompt.service.VersionService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 版本控制器
 * 处理技术栈版本获取相关接口
 */
@Slf4j
@RestController
@RequestMapping("/api/version")
@RequiredArgsConstructor
@Validated
public class VersionController {

    private final VersionService versionService;

    /**
     * 获取技术栈版本列表
     *
     * @param techStackId 技术栈ID
     * @return 版本列表
     */
    @GetMapping("/tech-stack/{techStackId}")
    public ApiResponse<List<String>> getTechStackVersions(@PathVariable Long techStackId) {
        log.info("获取技术栈版本列表: techStackId={}", techStackId);

        try {
            if (techStackId == null || techStackId <= 0) {
                return ApiResponse.fail("技术栈ID无效");
            }

            List<String> versions = versionService.getTechStackVersions(techStackId);

            return ApiResponse.ok(versions);
        } catch (Exception e) {
            log.error("获取技术栈版本列表失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取技术栈最新版本号
     *
     * @param techStackId 技术栈ID
     * @return 最新版本号
     */
    @GetMapping("/latest/{techStackId}")
    public ApiResponse<String> getLatestVersion(@PathVariable Long techStackId) {
        log.info("获取技术栈最新版本: techStackId={}", techStackId);

        try {
            if (techStackId == null || techStackId <= 0) {
                return ApiResponse.fail("技术栈ID无效");
            }

            String latestVersion = versionService.getLatestVersion(techStackId);

            return ApiResponse.ok(latestVersion);
        } catch (Exception e) {
            log.error("获取技术栈最新版本失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 刷新版本缓存
     * 强制调用 GitHub API 获取最新版本
     *
     * @param techStackId 技术栈ID
     * @return 刷新后的版本列表
     */
    @PostMapping("/refresh/{techStackId}")
    public ApiResponse<List<String>> refreshVersionCache(@PathVariable Long techStackId) {
        log.info("刷新版本缓存: techStackId={}", techStackId);

        try {
            if (techStackId == null || techStackId <= 0) {
                return ApiResponse.fail("技术栈ID无效");
            }

            List<String> versions = versionService.refreshVersionCache(techStackId);

            return ApiResponse.ok(versions);
        } catch (Exception e) {
            log.error("刷新版本缓存失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 清除过期的版本缓存
     * 仅供管理员调用
     *
     * @return 清除的缓存条数
     */
    @DeleteMapping("/cache/expired")
    public ApiResponse<Integer> clearExpiredCache() {
        log.info("清除过期的版本缓存");

        try {
            int count = versionService.clearExpiredCache();

            return ApiResponse.ok(count);
        } catch (Exception e) {
            log.error("清除过期缓存失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }
}
