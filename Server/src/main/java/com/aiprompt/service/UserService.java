package com.aiprompt.service;

import com.aiprompt.dto.RegisterRequest;
import com.aiprompt.entity.User;

/**
 * 用户业务服务接口
 */
public interface UserService {

    /**
     * 用户注册
     *
     * @param request 注册请求
     * @return 用户对象
     * @throws com.aiprompt.exception.BizException 用户名或邮箱已存在
     */
    User register(RegisterRequest request);

    /**
     * 根据用户名查询用户
     *
     * @param username 用户名
     * @return 用户对象，不存在返回 null
     */
    User getUserByUsername(String username);

    /**
     * 根据用户ID查询用户
     *
     * @param userId 用户ID
     * @return 用户对象，不存在返回 null
     */
    User getUserById(Long userId);

    /**
     * 根据邮箱查询用户
     *
     * @param email 邮箱
     * @return 用户对象，不存在返回 null
     */
    User getUserByEmail(String email);

    /**
     * 更新用户信息
     *
     * @param user 用户对象
     * @return true 更新成功，false 更新失败
     */
    boolean updateUser(User user);

    /**
     * 检查用户名是否已存在
     *
     * @param username 用户名
     * @return true 存在，false 不存在
     */
    boolean existsUsername(String username);

    /**
     * 检查邮箱是否已存在
     *
     * @param email 邮箱
     * @return true 存在，false 不存在
     */
    boolean existsEmail(String email);

    /**
     * 删除用户（逻辑删除）
     *
     * @param userId 用户ID
     * @return true 删除成功，false 删除失败
     */
    boolean deleteUser(Long userId);
}
