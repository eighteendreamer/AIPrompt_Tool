package com.aiprompt.mapper;

import com.aiprompt.entity.BackendStackConfig;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 后端技术栈配置表 Mapper
 */
@Mapper
public interface BackendStackConfigMapper extends BaseMapper<BackendStackConfig> {
}