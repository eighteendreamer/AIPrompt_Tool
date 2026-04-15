package com.aiprompt.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * 文件上传配置
 */
@Data
@Component
@ConfigurationProperties(prefix = "file.upload")
public class FileUploadConfig {
    
    /**
     * 上传文件保存路径
     */
    private String path;
    
    /**
     * 最大文件大小（字节）
     */
    private Long maxSize;
    
    /**
     * 允许的文件类型（逗号分隔）
     */
    private String allowedTypes;
}
