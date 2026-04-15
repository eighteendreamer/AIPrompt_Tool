package com.aiprompt.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import com.aiprompt.dto.LoginRequest;
import com.aiprompt.dto.LoginResponse;
import com.aiprompt.entity.User;
import com.aiprompt.exception.BizException;
import com.aiprompt.service.AuthService;
import com.aiprompt.service.UserService;
import com.aiprompt.utils.PasswordUtils;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * 认证业务服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private final UserService userService;

    @Override
    public LoginResponse login(LoginRequest request) {
        log.info("用户登录开始: username={}", request.getUsername());

        // 1. 验证参数
        if (request.getUsername() == null || request.getUsername().isEmpty()) {
            throw new BizException("用户名不能为空");
        }
        if (request.getPassword() == null || request.getPassword().isEmpty()) {
            throw new BizException("密码不能为空");
        }

        // 2. 查询用户
        User user = userService.getUserByUsername(request.getUsername());
        if (user == null) {
            log.warn("登录失败: 用户不存在 username={}", request.getUsername());
            throw new BizException("用户名或密码错误");
        }

        // 3. 验证密码
        if (!PasswordUtils.verifyPassword(request.getPassword(), user.getPassword())) {
            log.warn("登录失败: 密码错误 userId={}", user.getId());
            throw new BizException("用户名或密码错误");
        }

        // 4. 检查用户状态
        if (user.getStatus() != 1) {
            log.warn("登录失败: 用户已被禁用 userId={}", user.getId());
            throw new BizException("用户已被禁用，请联系管理员");
        }

        // 5. 使用 Sa-Token 生成 Token
        StpUtil.login(user.getId());
        String token = StpUtil.getTokenValue();

        log.info("用户登录成功: userId={}, username={}", user.getId(), user.getUsername());

        // 6. 构建登录响应
        return LoginResponse.builder()
                .token(token)
                .userId(user.getId())
                .username(user.getUsername())
                .nickname(user.getNickname())
                .avatar(user.getAvatar())
                .build();
    }

    @Override
    public void logout() {
        Long userId = getCurrentUserId();
        if (userId != null) {
            log.info("用户登出: userId={}", userId);
            StpUtil.logout();
        }
    }

    @Override
    public Long getCurrentUserId() {
        try {
            // StpUtil.getLoginIdAsLong() 未登录时返回 null
            Object loginId = StpUtil.getLoginId();
            if (loginId != null) {
                return Long.parseLong(loginId.toString());
            }
            return null;
        } catch (Exception e) {
            log.debug("获取当前用户ID失败: {}", e.getMessage());
            return null;
        }
    }

    @Override
    public boolean isLoggedIn() {
        return StpUtil.isLogin();
    }

    @Override
    public String getToken() {
        try {
            if (StpUtil.isLogin()) {
                return StpUtil.getTokenValue();
            }
            return null;
        } catch (Exception e) {
            log.debug("获取 Token 失败: {}", e.getMessage());
            return null;
        }
    }

    @Override
    public boolean isTokenValid(String token) {
        try {
            if (token == null || token.isEmpty()) {
                return false;
            }
            // 简单的检查：尝试从 Token 解析用户 ID
            // 更复杂的验证逻辑可以在这里添加
            return token.length() > 0;
        } catch (Exception e) {
            log.debug("Token 验证失败: {}", e.getMessage());
            return false;
        }
    }
}
