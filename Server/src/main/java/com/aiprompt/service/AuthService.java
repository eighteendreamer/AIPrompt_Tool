package com.aiprompt.service;

import com.aiprompt.dto.LoginRequest;
import com.aiprompt.dto.LoginResponse;

/**
 * 认证业务服务接口
 */
public interface AuthService {

    /**
     * 用户登录
     *
     * @param request 登录请求
     * @return 登录响应（包含 Token）
     * @throws com.aiprompt.exception.BizException 用户不存在或密码错误
     */
    LoginResponse login(LoginRequest request);

    /**
     * 用户登出
     * 移���用户的登录信息和 Token
     */
    void logout();

    /**
     * 获取当前登录用户的ID
     *
     * @return 用户ID，未登录返回 null
     */
    Long getCurrentUserId();

    /**
     * 检查用户是否已登录
     *
     * @return true 已登录，false 未登录
     */
    boolean isLoggedIn();

    /**
     * 根据用户ID获取当前登录用户的Token
     *
     * @return Token 字符串
     */
    String getToken();

    /**
     * 检查 Token 是否有效
     *
     * @param token Token 字符串
     * @return true Token 有效，false Token 无效或过期
     */
    boolean isTokenValid(String token);
}
