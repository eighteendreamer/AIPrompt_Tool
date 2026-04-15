package com.aiprompt.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * Electron 应用配置
 * 用于从命令行参数读取配置
 */
@Component
@ConfigurationProperties(prefix = "app.ai-model")
public class ElectronConfig {

    /**
     * AI 模型 API Key
     */
    private String apiKey;

    /**
     * AI 模型名称
     */
    private String modelName = "gpt-3.5-turbo";

    // Getters and Setters

    public String getApiKey() {
        return apiKey;
    }

    public void setApiKey(String apiKey) {
        this.apiKey = apiKey;
    }

    public String getModelName() {
        return modelName;
    }

    public void setModelName(String modelName) {
        this.modelName = modelName;
    }
}
