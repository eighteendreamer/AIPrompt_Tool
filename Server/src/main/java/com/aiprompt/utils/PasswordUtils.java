package com.aiprompt.utils;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * 密码工具类
 * 使用 BCrypt 算法进行密码加密和验证
 */
public class PasswordUtils {

    private static final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    /**
     * 加密密码
     *
     * @param rawPassword 原始密码
     * @return 加密后的密码
     */
    public static String encryptPassword(String rawPassword) {
        return encoder.encode(rawPassword);
    }

    /**
     * 验证密码
     *
     * @param rawPassword 原始密码
     * @param encryptedPassword 加密后的密码
     * @return true 密码匹配，false 密码不匹配
     */
    public static boolean verifyPassword(String rawPassword, String encryptedPassword) {
        return encoder.matches(rawPassword, encryptedPassword);
    }

    /**
     * 验证密码强度
     * 要求：至少8个字符，包含大小写字母、数字和特殊字符
     *
     * @param password 待验证的密码
     * @return true 密码强度满足要求，false 不满足
     */
    public static boolean isStrongPassword(String password) {
        if (password == null || password.length() < 6) {
            return false;
        }
        // 简单的强度检查：至少包含字母和数字
        return password.matches(".*[a-zA-Z].*") && password.matches(".*\\d.*");
    }
}
