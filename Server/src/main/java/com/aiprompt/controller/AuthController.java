package com.aiprompt.controller;

import com.aiprompt.dto.ApiResponse;
import com.aiprompt.dto.LoginRequest;
import com.aiprompt.dto.LoginResponse;
import com.aiprompt.dto.RegisterRequest;
import com.aiprompt.entity.User;
import com.aiprompt.service.AuthService;
import com.aiprompt.service.OperationLogService;
import com.aiprompt.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;

/**
 * 认证控制器
 * 处理用户注册、登录、登出等认证相关接口
 */
@Slf4j
@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
@Validated
public class AuthController {

    private final UserService userService;
    private final AuthService authService;
    private final OperationLogService operationLogService;

    /**
     * 用户注册
     *
     * @param request 注册请求
     * @return 注册结果
     */
    @PostMapping("/register")
    public ApiResponse<Void> register(@Valid @RequestBody RegisterRequest request,
                                      HttpServletRequest httpRequest) {
        log.info("用户注册: username={}", request.getUsername());

        try {
            User user = userService.register(request);

            // 记录操作日志
            String ipAddress = getClientIpAddress(httpRequest);
            operationLogService.logOperation(user.getId(), "register", "auth",
                    "用户注册成功", ipAddress);

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("用户注册失败: username={}, error={}", request.getUsername(), e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 用户登录
     *
     * @param request 登录请求
     * @return 登录响应（包含 Token）
     */
    @PostMapping("/login")
    public ApiResponse<LoginResponse> login(@Valid @RequestBody LoginRequest request,
                                           HttpServletRequest httpRequest) {
        log.info("用户登录: username={}", request.getUsername());

        try {
            LoginResponse response = authService.login(request);

            // 记录操作日志
            String ipAddress = getClientIpAddress(httpRequest);
            operationLogService.logOperation(response.getUserId(), "login", "auth",
                    "用户登录成功", ipAddress);

            return ApiResponse.ok(response);
        } catch (Exception e) {
            log.error("用户登录失败: username={}, error={}", request.getUsername(), e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 用户登出
     *
     * @return 登出结果
     */
    @PostMapping("/logout")
    public ApiResponse<Void> logout(HttpServletRequest httpRequest) {
        log.info("用户登出");

        try {
            Long userId = authService.getCurrentUserId();
            authService.logout();

            // 记录操作日志
            if (userId != null) {
                String ipAddress = getClientIpAddress(httpRequest);
                operationLogService.logOperation(userId, "logout", "auth",
                        "用户登出成功", ipAddress);
            }

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("用户登出失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 获取客户端 IP 地址
     */
    private String getClientIpAddress(HttpServletRequest request) {
        String[] headers = {"X-Forwarded-For", "Proxy-Client-IP", "WL-Proxy-Client-IP",
                            "HTTP_CLIENT_IP", "HTTP_X_FORWARDED_FOR", "X-Real-IP"};

        for (String header : headers) {
            String ip = request.getHeader(header);
            if (ip != null && !ip.isEmpty() && !"unknown".equalsIgnoreCase(ip)) {
                return ip.split(",")[0].trim();
            }
        }

        return request.getRemoteAddr();
    }
}
