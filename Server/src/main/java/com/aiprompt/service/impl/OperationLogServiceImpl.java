package com.aiprompt.service.impl;

import com.aiprompt.constants.Constants;
import com.aiprompt.entity.OperationLog;
import com.aiprompt.mapper.OperationLogMapper;
import com.aiprompt.service.OperationLogService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

/**
 * 操作日志服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class OperationLogServiceImpl implements OperationLogService {

    private final OperationLogMapper operationLogMapper;

    @Override
    public OperationLog logOperation(OperationLog operationLog) {
        log.debug("记录操作日志: userId={}, operationType={}", operationLog.getUserId(), operationLog.getOperationType());

        if (operationLog == null) {
            log.warn("操作日志对象为空");
            return null;
        }

        // 设置默认值
        if (operationLog.getIsDeleted() == null) {
            operationLog.setIsDeleted(Constants.NOT_DELETED);
        }

        LocalDateTime now = LocalDateTime.now();
        operationLog.setCreateTime(now);
        operationLog.setUpdateTime(now);

        // 插入数据库
        int rows = operationLogMapper.insert(operationLog);

        if (rows <= 0) {
            log.error("操作日志记录失败: userId={}", operationLog.getUserId());
            return null;
        }

        log.debug("操作日志记录成功: logId={}", operationLog.getId());
        return operationLog;
    }

    @Override
    public void logOperation(Long userId, String operationType, String operationModule,
                            String operationDesc, String ipAddress) {
        log.debug("快速记录操作日志: userId={}, operationType={}, operationModule={}",
                userId, operationType, operationModule);

        OperationLog operationLog = OperationLog.builder()
                .userId(userId)
                .operationType(operationType)
                .operationModule(operationModule)
                .operationDesc(operationDesc)
                .ipAddress(ipAddress)
                .isDeleted(Constants.NOT_DELETED)
                .createTime(LocalDateTime.now())
                .updateTime(LocalDateTime.now())
                .build();

        logOperation(operationLog);
    }
}
