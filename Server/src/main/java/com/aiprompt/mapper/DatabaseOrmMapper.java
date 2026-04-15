package com.aiprompt.mapper;

import com.aiprompt.entity.DatabaseOrm;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据库ORM框架配置表 Mapper
 */
@Mapper
public interface DatabaseOrmMapper extends BaseMapper<DatabaseOrm> {
}