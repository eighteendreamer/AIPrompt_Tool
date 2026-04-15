package com.aiprompt.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.aiprompt.dto.ApiResponse;
import com.aiprompt.dto.GenerationHistoryResponse;
import com.aiprompt.service.HistoryService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

/**
 * 生成历史控制器
 * 处理历史记录相关接口
 */
@Slf4j
@RestController
@RequestMapping("/api/history")
@RequiredArgsConstructor
@Validated
public class HistoryController {

    private final HistoryService historyService;

    /**
     * 获取用户生成历史列表
     *
     * @param pageNo 页号
     * @param pageSize 每页大小
     * @return 分页历史记录
     */
    @GetMapping("/list")
    public ApiResponse<Page<GenerationHistoryResponse>> getHistory(
            @RequestParam(defaultValue = "1") int pageNo,
            @RequestParam(defaultValue = "10") int pageSize) {
        log.info("获取用户生成历史: pageNo={}, pageSize={}", pageNo, pageSize);

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            // 验证分页参数
            if (pageNo < 1) pageNo = 1;
            if (pageSize < 1 || pageSize > 100) pageSize = 10;

            Page<GenerationHistoryResponse> result = historyService.getUserHistory(userId, pageNo, pageSize);

            return ApiResponse.ok(result);
        } catch (Exception e) {
            log.error("获取用户生成历史失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 搜索用户生成历史
     *
     * @param projectName 项目名称（模糊搜索）
     * @param pageNo 页号
     * @param pageSize 每页大小
     * @return 分页历史记录
     */
    @GetMapping("/search")
    public ApiResponse<Page<GenerationHistoryResponse>> searchHistory(
            @RequestParam(required = false) String projectName,
            @RequestParam(defaultValue = "1") int pageNo,
            @RequestParam(defaultValue = "10") int pageSize) {
        log.info("搜索用户生成历史: projectName={}, pageNo={}, pageSize={}", projectName, pageNo, pageSize);

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            // 验证分页参数
            if (pageNo < 1) pageNo = 1;
            if (pageSize < 1 || pageSize > 100) pageSize = 10;

            Page<GenerationHistoryResponse> result = historyService.searchHistory(userId, projectName, pageNo, pageSize);

            return ApiResponse.ok(result);
        } catch (Exception e) {
            log.error("搜索用户生成历史失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取历史记录详情
     *
     * @param historyId 历史记录ID
     * @return 历史记录详情
     */
    @GetMapping("/{historyId}")
    public ApiResponse<GenerationHistoryResponse> getHistoryDetail(@PathVariable Long historyId) {
        log.info("获取历史记录详情: historyId={}", historyId);

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            GenerationHistoryResponse result = historyService.getHistoryDetail(historyId, userId);

            return ApiResponse.ok(result);
        } catch (Exception e) {
            log.error("获取历史记录详情失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 删除历史记录
     *
     * @param historyId 历史记录ID
     * @return 删除结果
     */
    @DeleteMapping("/{historyId}")
    public ApiResponse<Void> deleteHistory(@PathVariable Long historyId) {
        log.info("删除历史记录: historyId={}", historyId);

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            boolean success = historyService.deleteHistory(historyId, userId);

            if (!success) {
                return ApiResponse.fail("历史记录删除失败");
            }

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("删除历史记录失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 清空所有历史记录
     *
     * @return 清除结果
     */
    @DeleteMapping("/all")
    public ApiResponse<Void> deleteAllHistory() {
        log.info("清空所有历史记录");

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            int count = historyService.deleteAllUserHistory(userId);
            log.info("清空历史记录成功: count={}", count);

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("清空历史记录失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }
}
