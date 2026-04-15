package com.aiprompt.constants;

/**
 * 常量定义
 */
public class Constants {

    /**
     * 生成状态
     */
    public static final String STATUS_PENDING = "pending";          // 待生成
    public static final String STATUS_PROCESSING = "processing";    // 生成中
    public static final String STATUS_SUCCESS = "success";          // 成功
    public static final String STATUS_FAILED = "failed";            // 失败

    /**
     * 用户状态
     */
    public static final int USER_STATUS_DISABLED = 0;   // 禁用
    public static final int USER_STATUS_NORMAL = 1;     // 正常

    /**
     * 逻辑删除
     */
    public static final int NOT_DELETED = 0;   // 未删除
    public static final int DELETED = 1;       // 已删除

    /**
     * 是否启用
     */
    public static final int NOT_ACTIVE = 0;    // 禁用
    public static final int ACTIVE = 1;        // 启用

    /**
     * 技术栈分类
     */
    public static final String CATEGORY_BACKEND = "backend";       // 后端
    public static final String CATEGORY_FRONTEND = "frontend";     // 前端
    public static final String CATEGORY_DATABASE = "database";     // 数据库
    public static final String CATEGORY_OTHER = "other";           // 其他

    /**
     * 主题
     */
    public static final String THEME_LIGHT = "light";  // 浅色
    public static final String THEME_DARK = "dark";    // 深色

    /**
     * 语言
     */
    public static final String LANGUAGE_ZH_CN = "zh-CN";   // 简体中文
    public static final String LANGUAGE_EN_US = "en-US";   // 英文

    /**
     * AI 模型相关
     */
    public static final String DEFAULT_MODEL_NAME = "GLM-4.6";
    public static final String DEFAULT_MODEL_BASE_URL = "https://api-inference.modelscope.cn";
    public static final String DEFAULT_MODEL_IDENTIFIER = "ZhipuAI/GLM-4.6";
    public static final int DEFAULT_MAX_TOKENS = 2048;
    public static final String DEFAULT_TEMPERATURE = "0.8";
    public static final String DEFAULT_TOP_P = "0.9";

    /**
     * GitHub API
     */
    public static final String GITHUB_API_BASE_URL = "https://api.github.com";
    public static final String GITHUB_RELEASES_ENDPOINT = "/repos/{owner}/{repo}/releases";

    /**
     * 版本缓存过期时间（7天，单位：毫秒）
     */
    public static final long VERSION_CACHE_EXPIRY_MS = 7 * 24 * 60 * 60 * 1000L;

    /**
     * 操作类型
     */
    public static final String OPERATION_LOGIN = "login";           // 登录
    public static final String OPERATION_REGISTER = "register";     // 注册
    public static final String OPERATION_LOGOUT = "logout";         // 登出
    public static final String OPERATION_GENERATE = "generate";     // 生成
    public static final String OPERATION_DELETE = "delete";         // 删除
    public static final String OPERATION_VIEW = "view";             // 查看
}
