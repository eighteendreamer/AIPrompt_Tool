package com.aiprompt.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.aiprompt.constants.Constants;
import com.aiprompt.entity.TechStack;
import com.aiprompt.exception.BizException;
import com.aiprompt.mapper.TechStackMapper;
import com.aiprompt.service.TechStackService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 技术栈服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class TechStackServiceImpl implements TechStackService {

    private final TechStackMapper techStackMapper;

    @Override
    public List<TechStack> getAllTechStacks() {
        log.info("获取所有技术栈列表");

        LambdaQueryWrapper<TechStack> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(TechStack::getIsDeleted, Constants.NOT_DELETED)
                .eq(TechStack::getIsActive, Constants.ACTIVE)
                .orderByAsc(TechStack::getSortOrder);

        List<TechStack> techStacks = techStackMapper.selectList(wrapper);

        log.info("获取所有技术栈列表成功: count={}", techStacks.size());
        return techStacks;
    }

    @Override
    public List<TechStack> getTechStacksByCategory(String category) {
        log.info("根据分类获取技术栈列表: category={}", category);

        if (category == null || category.isEmpty()) {
            throw new BizException("分类不能为空");
        }

        LambdaQueryWrapper<TechStack> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(TechStack::getCategory, category)
                .eq(TechStack::getIsDeleted, Constants.NOT_DELETED)
                .eq(TechStack::getIsActive, Constants.ACTIVE)
                .orderByAsc(TechStack::getSortOrder);

        List<TechStack> techStacks = techStackMapper.selectList(wrapper);

        log.info("根据分类获取技术栈列表成功: category={}, count={}", category, techStacks.size());
        return techStacks;
    }

    @Override
    public TechStack getTechStackById(Long techStackId) {
        log.info("根据ID获取技术栈: techStackId={}", techStackId);

        if (techStackId == null || techStackId <= 0) {
            throw new BizException("技术栈ID无效");
        }

        LambdaQueryWrapper<TechStack> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(TechStack::getId, techStackId)
                .eq(TechStack::getIsDeleted, Constants.NOT_DELETED);

        TechStack techStack = techStackMapper.selectOne(wrapper);

        if (techStack == null) {
            log.warn("技术栈不存在: techStackId={}", techStackId);
            throw new BizException("技术栈不存在");
        }

        log.info("根据ID获取技术栈成功: techStackId={}", techStackId);
        return techStack;
    }

    @Override
    public List<TechStack> getTechStacksByIds(List<Long> techStackIds) {
        log.info("根据ID列表批量获取技术栈: count={}", techStackIds.size());

        if (techStackIds == null || techStackIds.isEmpty()) {
            return List.of();
        }

        LambdaQueryWrapper<TechStack> wrapper = new LambdaQueryWrapper<>();
        wrapper.in(TechStack::getId, techStackIds)
                .eq(TechStack::getIsDeleted, Constants.NOT_DELETED)
                .orderByAsc(TechStack::getSortOrder);

        List<TechStack> techStacks = techStackMapper.selectList(wrapper);

        log.info("根据ID列表批量获取技术栈成功: found={}", techStacks.size());
        return techStacks;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public TechStack createTechStack(TechStack techStack) {
        log.info("创建技术栈: name={}", techStack.getName());

        if (techStack == null || techStack.getName() == null || techStack.getName().isEmpty()) {
            throw new BizException("技术栈名称不能为空");
        }

        // 设置默认值
        if (techStack.getIsDeleted() == null) {
            techStack.setIsDeleted(Constants.NOT_DELETED);
        }

        if (techStack.getIsActive() == null) {
            techStack.setIsActive(Constants.ACTIVE);
        }

        LocalDateTime now = LocalDateTime.now();
        techStack.setCreateTime(now);
        techStack.setUpdateTime(now);

        int rows = techStackMapper.insert(techStack);

        if (rows <= 0) {
            log.error("创建技术栈失败: name={}", techStack.getName());
            throw new BizException("创建技术栈失败");
        }

        log.info("创建技术栈成功: techStackId={}, name={}", techStack.getId(), techStack.getName());
        return techStack;
    }

    @Override
    public boolean updateTechStack(TechStack techStack) {
        log.info("更新技术栈: techStackId={}", techStack.getId());

        if (techStack == null || techStack.getId() == null || techStack.getId() <= 0) {
            log.warn("更新失败: 技术栈ID无效");
            return false;
        }

        techStack.setUpdateTime(LocalDateTime.now());

        int rows = techStackMapper.updateById(techStack);

        if (rows > 0) {
            log.info("更新技术栈成功: techStackId={}", techStack.getId());
        } else {
            log.warn("更新技术栈失败: techStackId={}", techStack.getId());
        }

        return rows > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteTechStack(Long techStackId) {
        log.info("删除技术栈: techStackId={}", techStackId);

        if (techStackId == null || techStackId <= 0) {
            log.warn("删除失败: 技术栈ID无效");
            return false;
        }

        // 检查技术栈是否存在
        TechStack techStack = getTechStackById(techStackId);

        // 逻辑删除
        TechStack deleteRecord = new TechStack();
        deleteRecord.setId(techStackId);
        deleteRecord.setIsDeleted(Constants.DELETED);
        deleteRecord.setUpdateTime(LocalDateTime.now());

        int rows = techStackMapper.updateById(deleteRecord);

        if (rows > 0) {
            log.info("删除技术栈成功: techStackId={}", techStackId);
        } else {
            log.warn("删除技术栈失败: techStackId={}", techStackId);
        }

        return rows > 0;
    }

    @Override
    public boolean existsTechStack(Long techStackId) {
        if (techStackId == null || techStackId <= 0) {
            return false;
        }

        LambdaQueryWrapper<TechStack> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(TechStack::getId, techStackId)
                .eq(TechStack::getIsDeleted, Constants.NOT_DELETED);

        return techStackMapper.exists(wrapper);
    }
}
