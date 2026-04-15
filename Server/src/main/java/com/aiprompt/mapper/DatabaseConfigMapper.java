package com.aiprompt.mapper;

import com.aiprompt.entity.DatabaseConfig;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据库配置表 Mapper
 */
@Mapper
public interface DatabaseConfigMapper extends BaseMapper<DatabaseConfig> {
}