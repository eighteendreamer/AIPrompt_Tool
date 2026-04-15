package com.aiprompt.service;

import java.util.Map;

/**
 * 技术栈配置服务接口
 */
public interface ConfigService {

    /**
     * 获取后端技术栈配置
     *
     * @return 后端技术栈配置Map
     */
    Map<String, Object> getBackendConfig();

    /**
     * 获取前端技术栈配置
     *
     * @return 前端技术栈配置Map
     */
    Map<String, Object> getFrontendConfig();

    /**
     * 获取数据库配置
     *
     * @return 数据库配置Map
     */
    Map<String, Object> getDatabaseConfig();
}