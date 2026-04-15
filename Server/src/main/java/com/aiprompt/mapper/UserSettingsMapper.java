package com.aiprompt.mapper;

import com.aiprompt.entity.UserSettings;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户设置表 Mapper
 */
@Mapper
public interface UserSettingsMapper extends BaseMapper<UserSettings> {
}
