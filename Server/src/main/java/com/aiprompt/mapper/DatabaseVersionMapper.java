package com.aiprompt.mapper;

import com.aiprompt.entity.DatabaseVersion;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据库版本表 Mapper
 */
@Mapper
public interface DatabaseVersionMapper extends BaseMapper<DatabaseVersion> {
}