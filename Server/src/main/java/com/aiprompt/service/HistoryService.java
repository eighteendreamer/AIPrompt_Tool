package com.aiprompt.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.aiprompt.dto.GenerationHistoryResponse;
import com.aiprompt.entity.GenerationHistory;

/**
 * 生成历史服务接口
 */
public interface HistoryService {

    /**
     * 获取用户的生成历史列表（分页）
     *
     * @param userId 用户ID
     * @param pageNo 页号
     * @param pageSize 每页大小
     * @return 分页结果
     */
    Page<GenerationHistoryResponse> getUserHistory(Long userId, int pageNo, int pageSize);

    /**
     * 搜索用户的生成历史
     *
     * @param userId 用户ID
     * @param projectName 项目名称（模糊搜索）
     * @param pageNo 页号
     * @param pageSize 每页大小
     * @return 分页结果
     */
    Page<GenerationHistoryResponse> searchHistory(Long userId, String projectName, int pageNo, int pageSize);

    /**
     * 获取历史记录详情
     *
     * @param historyId 历史记录ID
     * @param userId 用户ID（防止跨用户访问）
     * @return 历史记录详情
     * @throws com.aiprompt.exception.BizException 历史记录不存在或无权限访问
     */
    GenerationHistoryResponse getHistoryDetail(Long historyId, Long userId);

    /**
     * 创建生成历史记录
     *
     * @param history 生成历史对象
     * @return 创建的历史记录
     */
    GenerationHistory createHistory(GenerationHistory history);

    /**
     * 更新生成历史记录（如更新生成状态）
     *
     * @param history 生成历史对象
     * @return true 更新成功，false 更新失败
     */
    boolean updateHistory(GenerationHistory history);

    /**
     * 删除历史记录（逻辑删除）
     *
     * @param historyId 历史记录ID
     * @param userId 用户ID（防止跨用户删除）
     * @return true 删除成功，false 删除失败
     * @throws com.aiprompt.exception.BizException 历史记录不存在或无权限访问
     */
    boolean deleteHistory(Long historyId, Long userId);

    /**
     * 删除用户所有历史记录
     *
     * @param userId 用户ID
     * @return 删除的记录数
     */
    int deleteAllUserHistory(Long userId);
}
