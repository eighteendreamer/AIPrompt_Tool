package com.aiprompt.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.aiprompt.constants.Constants;
import com.aiprompt.dto.GenerationHistoryResponse;
import com.aiprompt.entity.GenerationHistory;
import com.aiprompt.exception.BizException;
import com.aiprompt.mapper.GenerationHistoryMapper;
import com.aiprompt.service.HistoryService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.stream.Collectors;

/**
 * 生成历史服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class HistoryServiceImpl implements HistoryService {

    private final GenerationHistoryMapper generationHistoryMapper;

    @Override
    public Page<GenerationHistoryResponse> getUserHistory(Long userId, int pageNo, int pageSize) {
        log.info("获取用户生成历史: userId={}, pageNo={}, pageSize={}", userId, pageNo, pageSize);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        // 创建分页对象
        Page<GenerationHistory> page = new Page<>(pageNo, pageSize);

        // 构建查询条件
        LambdaQueryWrapper<GenerationHistory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GenerationHistory::getUserId, userId)
                .eq(GenerationHistory::getIsDeleted, Constants.NOT_DELETED)
                .orderByDesc(GenerationHistory::getCreateTime);

        // 执行查询
        Page<GenerationHistory> resultPage = generationHistoryMapper.selectPage(page, wrapper);

        // 转换为响应对象
        Page<GenerationHistoryResponse> responsePage = new Page<>();
        responsePage.setCurrent(resultPage.getCurrent());
        responsePage.setSize(resultPage.getSize());
        responsePage.setTotal(resultPage.getTotal());
        responsePage.setPages(resultPage.getPages());
        responsePage.setRecords(
                resultPage.getRecords().stream()
                        .map(this::entityToResponse)
                        .collect(Collectors.toList())
        );

        log.info("获取用户生成历史成功: userId={}, count={}", userId, resultPage.getRecords().size());
        return responsePage;
    }

    @Override
    public Page<GenerationHistoryResponse> searchHistory(Long userId, String projectName, int pageNo, int pageSize) {
        log.info("搜索用户生成历史: userId={}, projectName={}, pageNo={}, pageSize={}", userId, projectName, pageNo, pageSize);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        // 创建分页对象
        Page<GenerationHistory> page = new Page<>(pageNo, pageSize);

        // 构建查询条件
        LambdaQueryWrapper<GenerationHistory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GenerationHistory::getUserId, userId)
                .eq(GenerationHistory::getIsDeleted, Constants.NOT_DELETED);

        if (projectName != null && !projectName.isEmpty()) {
            wrapper.like(GenerationHistory::getProjectName, projectName);
        }

        wrapper.orderByDesc(GenerationHistory::getCreateTime);

        // 执行查询
        Page<GenerationHistory> resultPage = generationHistoryMapper.selectPage(page, wrapper);

        // 转换为响应对象
        Page<GenerationHistoryResponse> responsePage = new Page<>();
        responsePage.setCurrent(resultPage.getCurrent());
        responsePage.setSize(resultPage.getSize());
        responsePage.setTotal(resultPage.getTotal());
        responsePage.setPages(resultPage.getPages());
        responsePage.setRecords(
                resultPage.getRecords().stream()
                        .map(this::entityToResponse)
                        .collect(Collectors.toList())
        );

        log.info("搜索用户生成历史成功: userId={}, count={}", userId, resultPage.getRecords().size());
        return responsePage;
    }

    @Override
    public GenerationHistoryResponse getHistoryDetail(Long historyId, Long userId) {
        log.info("获取历史记录详情: historyId={}, userId={}", historyId, userId);

        if (historyId == null || historyId <= 0) {
            throw new BizException("历史记录ID无效");
        }

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        // 构建查询条件（确保是用户自己的历史记录）
        LambdaQueryWrapper<GenerationHistory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GenerationHistory::getId, historyId)
                .eq(GenerationHistory::getUserId, userId)
                .eq(GenerationHistory::getIsDeleted, Constants.NOT_DELETED);

        GenerationHistory history = generationHistoryMapper.selectOne(wrapper);

        if (history == null) {
            log.warn("历史记录不存在或无权限访问: historyId={}, userId={}", historyId, userId);
            throw new BizException("历史记录不存在或无权限访问");
        }

        log.info("获取历史记录详情成功: historyId={}", historyId);
        return entityToResponse(history);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public GenerationHistory createHistory(GenerationHistory history) {
        log.info("创建生成历史记录: userId={}", history.getUserId());

        if (history == null || history.getUserId() == null || history.getUserId() <= 0) {
            throw new BizException("用户ID无效");
        }

        // 设置默认值
        if (history.getIsDeleted() == null) {
            history.setIsDeleted(Constants.NOT_DELETED);
        }

        if (history.getGenerationStatus() == null || history.getGenerationStatus().isEmpty()) {
            history.setGenerationStatus(Constants.STATUS_PENDING);
        }

        LocalDateTime now = LocalDateTime.now();
        history.setCreateTime(now);
        history.setUpdateTime(now);

        // 插入数据库
        int rows = generationHistoryMapper.insert(history);

        if (rows <= 0) {
            log.error("创建生成历史记录失败: userId={}", history.getUserId());
            throw new BizException("创建历史记录失败");
        }

        log.info("创建生成历史记录成功: historyId={}", history.getId());
        return history;
    }

    @Override
    public boolean updateHistory(GenerationHistory history) {
        log.info("更新生成历史记录: historyId={}", history.getId());

        if (history == null || history.getId() == null || history.getId() <= 0) {
            log.warn("更新失败: 历史记录ID无效");
            return false;
        }

        history.setUpdateTime(LocalDateTime.now());

        int rows = generationHistoryMapper.updateById(history);

        if (rows > 0) {
            log.info("更新生成历史记录成功: historyId={}", history.getId());
        } else {
            log.warn("更新生成历史记录失败: historyId={}", history.getId());
        }

        return rows > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteHistory(Long historyId, Long userId) {
        log.info("删除历史记录: historyId={}, userId={}", historyId, userId);

        if (historyId == null || historyId <= 0 || userId == null || userId <= 0) {
            log.warn("删除失败: 参数无效");
            return false;
        }

        // 先检查历史记录是否属于该用户
        LambdaQueryWrapper<GenerationHistory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GenerationHistory::getId, historyId)
                .eq(GenerationHistory::getUserId, userId)
                .eq(GenerationHistory::getIsDeleted, Constants.NOT_DELETED);

        GenerationHistory history = generationHistoryMapper.selectOne(wrapper);

        if (history == null) {
            log.warn("历史记录不存在或无权限访问: historyId={}, userId={}", historyId, userId);
            throw new BizException("历史记录不存在或无权限访问");
        }

        // 逻辑删除
        GenerationHistory deleteRecord = new GenerationHistory();
        deleteRecord.setId(historyId);
        deleteRecord.setIsDeleted(Constants.DELETED);
        deleteRecord.setUpdateTime(LocalDateTime.now());

        int rows = generationHistoryMapper.updateById(deleteRecord);

        if (rows > 0) {
            log.info("删除历史记录成功: historyId={}", historyId);
        } else {
            log.warn("删除历史记录失败: historyId={}", historyId);
        }

        return rows > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public int deleteAllUserHistory(Long userId) {
        log.info("删除用户所有历史记录: userId={}", userId);

        if (userId == null || userId <= 0) {
            throw new BizException("用户ID无效");
        }

        // 构建更新条件
        LambdaQueryWrapper<GenerationHistory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GenerationHistory::getUserId, userId)
                .eq(GenerationHistory::getIsDeleted, Constants.NOT_DELETED);

        GenerationHistory deleteRecord = new GenerationHistory();
        deleteRecord.setIsDeleted(Constants.DELETED);
        deleteRecord.setUpdateTime(LocalDateTime.now());

        int rows = generationHistoryMapper.update(deleteRecord, wrapper);

        log.info("删除用户所有历史记录成功: userId={}, count={}", userId, rows);
        return rows;
    }

    /**
     * 将 Entity 转换为 Response
     */
    private GenerationHistoryResponse entityToResponse(GenerationHistory entity) {
        return GenerationHistoryResponse.builder()
                .id(entity.getId())
                .projectName(entity.getProjectName())
                .projectDescription(entity.getProjectDescription())
                .promptContent(entity.getPromptContent())
                .ddlContent(entity.getDdlContent())
                .apiDocContent(entity.getApiDocContent())
                .generationStatus(entity.getGenerationStatus())
                .createTime(entity.getCreateTime())
                .build();
    }
}
