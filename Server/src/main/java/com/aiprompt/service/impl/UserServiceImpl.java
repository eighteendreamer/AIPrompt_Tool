package com.aiprompt.service.impl;

import com.aiprompt.constants.Constants;
import com.aiprompt.dto.RegisterRequest;
import com.aiprompt.entity.User;
import com.aiprompt.entity.UserSettings;
import com.aiprompt.exception.BizException;
import com.aiprompt.mapper.UserMapper;
import com.aiprompt.mapper.UserSettingsMapper;
import com.aiprompt.service.UserService;
import com.aiprompt.utils.PasswordUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

/**
 * 用户业务服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserMapper userMapper;
    private final UserSettingsMapper userSettingsMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public User register(RegisterRequest request) {
        log.info("用户注册开始: username={}", request.getUsername());

        // 1. 检查用户名是否已存在
        if (existsUsername(request.getUsername())) {
            log.warn("用户名已存在: {}", request.getUsername());
            throw new BizException("用户名已存在");
        }

        // 2. 检查邮箱是否已存在
        if (request.getEmail() != null && existsEmail(request.getEmail())) {
            log.warn("邮箱已存在: {}", request.getEmail());
            throw new BizException("邮箱已存在");
        }

        // 3. 创建用户对象
        User user = User.builder()
                .username(request.getUsername())
                .password(PasswordUtils.encryptPassword(request.getPassword()))
                .email(request.getEmail())
                .nickname(request.getNickname() != null ? request.getNickname() : request.getUsername())
                .avatar(null)
                .status(Constants.USER_STATUS_NORMAL)
                .isDeleted(Constants.NOT_DELETED)
                .createTime(LocalDateTime.now())
                .updateTime(LocalDateTime.now())
                .build();

        // 4. 保存用户到数据库
        int rows = userMapper.insert(user);
        if (rows <= 0) {
            log.error("用户注册失败: username={}", request.getUsername());
            throw new BizException("用户注册失败");
        }

        log.info("用户注册成功: userId={}, username={}", user.getId(), user.getUsername());

        // 5. 创建用户默认设置
        UserSettings settings = UserSettings.builder()
                .userId(user.getId())
                .theme(Constants.THEME_LIGHT)
                .language(Constants.LANGUAGE_ZH_CN)
                .isDeleted(Constants.NOT_DELETED)
                .createTime(LocalDateTime.now())
                .updateTime(LocalDateTime.now())
                .build();

        int settingsRows = userSettingsMapper.insert(settings);
        if (settingsRows <= 0) {
            log.warn("用户默认设置创建失败: userId={}", user.getId());
            // 不抛出异常，允许用户正常使用
        }

        return user;
    }

    @Override
    public User getUserByUsername(String username) {
        if (username == null || username.isEmpty()) {
            return null;
        }

        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getUsername, username)
                .eq(User::getIsDeleted, Constants.NOT_DELETED);

        return userMapper.selectOne(wrapper);
    }

    @Override
    public User getUserById(Long userId) {
        if (userId == null || userId <= 0) {
            return null;
        }

        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getId, userId)
                .eq(User::getIsDeleted, Constants.NOT_DELETED);

        return userMapper.selectOne(wrapper);
    }

    @Override
    public User getUserByEmail(String email) {
        if (email == null || email.isEmpty()) {
            return null;
        }

        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getEmail, email)
                .eq(User::getIsDeleted, Constants.NOT_DELETED);

        return userMapper.selectOne(wrapper);
    }

    @Override
    public boolean updateUser(User user) {
        if (user == null || user.getId() == null || user.getId() <= 0) {
            log.warn("更新用户失败: 用户对象或ID无效");
            return false;
        }

        user.setUpdateTime(LocalDateTime.now());
        int rows = userMapper.updateById(user);

        if (rows > 0) {
            log.info("用户信息更新成功: userId={}", user.getId());
        } else {
            log.warn("用户信息更新失败: userId={}", user.getId());
        }

        return rows > 0;
    }

    @Override
    public boolean existsUsername(String username) {
        if (username == null || username.isEmpty()) {
            return false;
        }

        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getUsername, username)
                .eq(User::getIsDeleted, Constants.NOT_DELETED);

        return userMapper.exists(wrapper);
    }

    @Override
    public boolean existsEmail(String email) {
        if (email == null || email.isEmpty()) {
            return false;
        }

        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(User::getEmail, email)
                .eq(User::getIsDeleted, Constants.NOT_DELETED);

        return userMapper.exists(wrapper);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteUser(Long userId) {
        if (userId == null || userId <= 0) {
            log.warn("删除用户失败: 用户ID无效");
            return false;
        }

        User user = new User();
        user.setId(userId);
        user.setIsDeleted(Constants.DELETED);
        user.setUpdateTime(LocalDateTime.now());

        int rows = userMapper.updateById(user);

        if (rows > 0) {
            log.info("用户删除成功: userId={}", userId);
        } else {
            log.warn("用户删除失败: userId={}", userId);
        }

        return rows > 0;
    }
}
