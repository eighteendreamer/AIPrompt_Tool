package com.aiprompt.mapper;

import com.aiprompt.entity.DatabaseConnectionPool;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据库连接池配置表 Mapper
 */
@Mapper
public interface DatabaseConnectionPoolMapper extends BaseMapper<DatabaseConnectionPool> {
}