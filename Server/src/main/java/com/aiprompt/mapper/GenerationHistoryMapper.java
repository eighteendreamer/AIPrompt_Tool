package com.aiprompt.mapper;

import com.aiprompt.entity.GenerationHistory;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目生成历史表 Mapper
 */
@Mapper
public interface GenerationHistoryMapper extends BaseMapper<GenerationHistory> {
}
