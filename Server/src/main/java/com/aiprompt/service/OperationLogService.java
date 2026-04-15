package com.aiprompt.service;

import com.aiprompt.entity.OperationLog;

/**
 * 操作日志服务接口
 */
public interface OperationLogService {

    /**
     * 记录操作日志
     *
     * @param operationLog 操作日志对象
     * @return 保存的日志对象
     */
    OperationLog logOperation(OperationLog operationLog);

    /**
     * 快速记录操作日志
     *
     * @param userId 用户ID
     * @param operationType 操作类型
     * @param operationModule 操作模块
     * @param operationDesc 操作描述
     * @param ipAddress IP地址
     */
    void logOperation(Long userId, String operationType, String operationModule,
                     String operationDesc, String ipAddress);
}
