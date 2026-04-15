package com.aiprompt.service;

import com.aiprompt.entity.TechStack;

import java.util.List;

/**
 * 技术栈服务接口
 * 负责管理技术栈信息
 */
public interface TechStackService {

    /**
     * 获取所有可用的技术栈列表
     *
     * @return 技术栈列表
     */
    List<TechStack> getAllTechStacks();

    /**
     * 根据分类获取技术栈列表
     *
     * @param category 技术栈分类（backend/frontend/database/other）
     * @return 技术栈列表
     */
    List<TechStack> getTechStacksByCategory(String category);

    /**
     * 根据ID获取技术栈
     *
     * @param techStackId 技术栈ID
     * @return 技术栈对象
     * @throws com.aiprompt.exception.BizException 技术栈不存在
     */
    TechStack getTechStackById(Long techStackId);

    /**
     * 根据ID列表批量获取技术栈
     *
     * @param techStackIds 技术栈ID列表
     * @return 技术栈列表
     */
    List<TechStack> getTechStacksByIds(List<Long> techStackIds);

    /**
     * 创建新的技术栈
     *
     * @param techStack 技术栈对象
     * @return 创建的技术栈
     */
    TechStack createTechStack(TechStack techStack);

    /**
     * 更新技术栈信息
     *
     * @param techStack 技术栈对象
     * @return true 更新成功，false 更新失败
     */
    boolean updateTechStack(TechStack techStack);

    /**
     * 删除技术栈（逻辑删除）
     *
     * @param techStackId 技术栈ID
     * @return true 删除成功，false 删除失败
     */
    boolean deleteTechStack(Long techStackId);

    /**
     * 检查技术栈是否存在
     *
     * @param techStackId 技术栈ID
     * @return true 存在，false 不存在
     */
    boolean existsTechStack(Long techStackId);
}
