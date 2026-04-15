package com.aiprompt.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.aiprompt.config.FileUploadConfig;
import com.aiprompt.dto.ApiResponse;
import com.aiprompt.entity.User;
import com.aiprompt.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.UUID;

/**
 * 用户控制器
 * 处理用户信息相关接口
 */
@Slf4j
@RestController
@RequestMapping("/api/user")
@RequiredArgsConstructor
@Validated
public class UserController {

    private final UserService userService;
    private final FileUploadConfig fileUploadConfig;

    /**
     * 获取当前登录用户信息
     *
     * @return 用户信息
     */
    @GetMapping("/info")
    public ApiResponse<User> getUserInfo() {
        log.info("获取当前用户信息");

        try {
            // 从 Sa-Token 获取当前用户ID
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            User user = userService.getUserById(userId);

            if (user == null) {
                return ApiResponse.fail(404, "用户不存在");
            }

            // 不返回密码字段
            user.setPassword(null);

            return ApiResponse.ok(user);
        } catch (Exception e) {
            log.error("获取用户信息失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 更新用户昵称
     *
     * @param nickname 新昵称
     * @return 更新结果
     */
    @PutMapping("/nickname")
    public ApiResponse<Void> updateNickname(@RequestParam String nickname) {
        log.info("更新用户昵称: nickname={}", nickname);

        try {
            if (nickname == null || nickname.isEmpty() || nickname.length() > 50) {
                return ApiResponse.fail("昵称长度应在 1-50 之间");
            }

            Long userId = StpUtil.getLoginIdAsLong();
            User user = userService.getUserById(userId);

            if (user == null) {
                return ApiResponse.fail(404, "用户不存在");
            }

            user.setNickname(nickname);
            boolean success = userService.updateUser(user);

            if (!success) {
                return ApiResponse.fail("昵称更新失败");
            }

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("更新用户昵称失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 更新用户头像
     *
     * @param avatar 头像 URL
     * @return 更新结果
     */
    @PutMapping("/avatar")
    public ApiResponse<Void> updateAvatar(@RequestParam String avatar) {
        log.info("更新用户头像");

        try {
            if (avatar == null || avatar.isEmpty() || avatar.length() > 255) {
                return ApiResponse.fail("头像 URL 长度应在 1-255 之间");
            }

            Long userId = StpUtil.getLoginIdAsLong();
            User user = userService.getUserById(userId);

            if (user == null) {
                return ApiResponse.fail(404, "用户不存在");
            }

            user.setAvatar(avatar);
            boolean success = userService.updateUser(user);

            if (!success) {
                return ApiResponse.fail("头像更新失败");
            }

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("更新用户头像失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 上传头像文件
     *
     * @param file 上传的图片文件
     * @return 更新结果
     */
    @PostMapping("/avatar/upload")
    public ApiResponse<HashMap<String, String>> uploadAvatar(@RequestParam("file") MultipartFile file) {
        log.info("上传用户头像文件: filename={}", file.getOriginalFilename());

        try {
            // 验证文件是否为空
            if (file.isEmpty()) {
                return ApiResponse.fail("文件不能为空");
            }

            // 验证文件大小
            if (file.getSize() > fileUploadConfig.getMaxSize()) {
                return ApiResponse.fail("文件大小不能超过" + (fileUploadConfig.getMaxSize() / 1024 / 1024) + "MB");
            }

            // 验证文件类型
            String contentType = file.getContentType();
            if (contentType == null || !isAllowedType(contentType)) {
                return ApiResponse.fail("只能上传图片文件");
            }

            // 获取上传文件的原始名称
            String originalFileName = file.getOriginalFilename();
            if (originalFileName == null) {
                return ApiResponse.fail("获取文件名失败");
            }

            // 生成唯一的文件名
            String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
            String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

            // 确保上传目录存在
            String uploadPath = fileUploadConfig.getPath();
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                if (!uploadDir.mkdirs()) {
                    log.error("创建上传目录失败: {}", uploadPath);
                    return ApiResponse.fail("创建上传目录失败");
                }
            }

            // 保存文件到本地
            String filePath = uploadPath + File.separator + uniqueFileName;
            file.transferTo(new File(filePath));
            log.info("文件已保存: {}", filePath);

            // 构建相对路径URL
            String avatarUrl = "/upload/" + uniqueFileName;

            // 更新用户头像
            Long userId = StpUtil.getLoginIdAsLong();
            User user = userService.getUserById(userId);

            if (user == null) {
                return ApiResponse.fail(404, "用户不存在");
            }

            user.setAvatar(avatarUrl);
            boolean success = userService.updateUser(user);

            if (!success) {
                return ApiResponse.fail("头像上传失败");
            }

            // 返回头像URL
            HashMap<String, String> result = new HashMap<>();
            result.put("avatar", avatarUrl);
            return ApiResponse.ok(result);
        } catch (IOException e) {
            log.error("保存文件失败: error={}", e.getMessage());
            return ApiResponse.fail("保存文件失败");
        } catch (Exception e) {
            log.error("上传用户头像失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }

    /**
     * 判断文件类型是否允许
     */
    private boolean isAllowedType(String contentType) {
        String[] allowedTypes = fileUploadConfig.getAllowedTypes().split(",");
        for (String type : allowedTypes) {
            if (contentType.equals(type.trim())) {
                return true;
            }
        }
        return false;
    }

    /**
     * 删除用户账户
     * 此操作不可逆！
     *
     * @return 删除结果
     */
    @DeleteMapping("/account")
    public ApiResponse<Void> deleteAccount() {

        try {
            Long userId = StpUtil.getLoginIdAsLong();

            if (userId == null) {
                return ApiResponse.fail(401, "用户未登录");
            }

            boolean success = userService.deleteUser(userId);

            if (!success) {
                return ApiResponse.fail("账户删除失败");
            }

            // 删除用户的会话和Token
            StpUtil.logout();

            return ApiResponse.ok();
        } catch (Exception e) {
            log.error("删除用户账户失败: error={}", e.getMessage());
            return ApiResponse.fail(e.getMessage());
        }
    }
}
