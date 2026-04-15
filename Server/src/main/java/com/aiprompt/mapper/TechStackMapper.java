package com.aiprompt.mapper;

import com.aiprompt.entity.TechStack;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 技术栈配置表 Mapper
 */
@Mapper
public interface TechStackMapper extends BaseMapper<TechStack> {
}
