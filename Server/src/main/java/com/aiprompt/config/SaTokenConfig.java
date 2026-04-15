package com.aiprompt.config;

import cn.dev33.satoken.interceptor.SaInterceptor;
import cn.dev33.satoken.router.SaRouter;
import cn.dev33.satoken.stp.StpUtil;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Sa-Token 权限认证配置
 */
@Configuration
public class SaTokenConfig implements WebMvcConfigurer {

    /**
     * 注册 Sa-Token 拦截器
     */
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // 注册 Sa-Token 拦截器
        registry.addInterceptor(new SaInterceptor(handle -> {
            // 所有需要登录的接口（使用白名单模式，只拦截需要登录的接口）
            SaRouter.match("/api/**")
                // 排除不需要登录的认证接口
                .notMatch("/api/auth/login")
                .notMatch("/api/auth/register")
                // 排除不需要登录的配置接口
                .notMatch("/api/generator/backend-config")
                .notMatch("/api/generator/frontend-config")
                .notMatch("/api/generator/database-config")
                .notMatch("/api/generator/tech-stacks")
                .notMatch("/api/generator/tech-stacks/category/**")
                // 执行登录校验
                .check(r -> StpUtil.checkLogin());
        })).addPathPatterns("/**");
    }
}
