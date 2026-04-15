package com.aiprompt.mapper;

import com.aiprompt.entity.DatabaseCache;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据库兼容缓存表 Mapper
 */
@Mapper
public interface DatabaseCacheMapper extends BaseMapper<DatabaseCache> {
}