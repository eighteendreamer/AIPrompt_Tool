package com.aiprompt.service.impl;

import com.aiprompt.entity.*;
import com.aiprompt.mapper.*;
import com.aiprompt.service.ConfigService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 技术栈配置服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ConfigServiceImpl implements ConfigService {

    private final BackendStackConfigMapper backendStackConfigMapper;
    private final BackendStackOptionMapper backendStackOptionMapper;
    private final FrontendStackConfigMapper frontendStackConfigMapper;
    private final FrontendStackOptionMapper frontendStackOptionMapper;
    private final DatabaseConfigMapper databaseConfigMapper;
    private final DatabaseVersionMapper databaseVersionMapper;
    private final DatabaseOrmMapper databaseOrmMapper;
    private final DatabaseCacheMapper databaseCacheMapper;
    private final DatabaseConnectionPoolMapper databaseConnectionPoolMapper;
    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    public Map<String, Object> getBackendConfig() {
        Map<String, Object> result = new LinkedHashMap<>();

        // 查询所有启用的后端技术栈配置
        List<BackendStackConfig> configs = backendStackConfigMapper.selectList(
            new LambdaQueryWrapper<BackendStackConfig>()
                .eq(BackendStackConfig::getIsActive, 1)
                .eq(BackendStackConfig::getIsDeleted, 0)
                .orderByAsc(BackendStackConfig::getSortOrder)
        );

        for (BackendStackConfig config : configs) {
            Map<String, Object> langConfig = new LinkedHashMap<>();
            langConfig.put("status", config.getStatus());

            // 查询该技术栈的所有选项
            List<BackendStackOption> options = backendStackOptionMapper.selectList(
                new LambdaQueryWrapper<BackendStackOption>()
                    .eq(BackendStackOption::getStackId, config.getId())
                    .eq(BackendStackOption::getIsActive, 1)
                    .eq(BackendStackOption::getIsDeleted, 0)
                    .orderByAsc(BackendStackOption::getSortOrder)
            );

            // 按选项类型分组
            Map<String, List<String>> groupedOptions = options.stream()
                .collect(Collectors.groupingBy(
                    BackendStackOption::getOptionType,
                    LinkedHashMap::new,
                    Collectors.mapping(BackendStackOption::getOptionName, Collectors.toList())
                ));

            // 将分组后的选项添加到配置中
            for (Map.Entry<String, List<String>> entry : groupedOptions.entrySet()) {
                String optionType = entry.getKey();
                List<String> optionNames = entry.getValue();

                // 转换optionType为驼峰命名
                String camelCaseType = toCamelCase(optionType);

                // 特殊处理微服务生态系统
                if (optionType.startsWith("microservices_")) {
                    Map<String, Object> microservices = (Map<String, Object>)
                        langConfig.computeIfAbsent("microservicesEcosystem", k -> new LinkedHashMap<>());

                    if (optionType.equals("microservices_registry_config")) {
                        // 获取第一个选项的optionValue作为suite
                        options.stream()
                            .filter(opt -> opt.getOptionType().equals(optionType))
                            .findFirst()
                            .ifPresent(opt -> microservices.put("suite", opt.getOptionValue()));
                        microservices.put("registryConfig", optionNames);
                    } else {
                        String msKey = toCamelCase(optionType.replace("microservices_", ""));
                        microservices.put(msKey, optionNames);
                    }
                } else {
                    langConfig.put(camelCaseType, optionNames);
                }
            }

            result.put(config.getLanguage(), langConfig);
        }

        return result;
    }

    @Override
    public Map<String, Object> getFrontendConfig() {
        Map<String, Object> result = new LinkedHashMap<>();

        // 查询所有启用的前端技术栈配置
        List<FrontendStackConfig> configs = frontendStackConfigMapper.selectList(
            new LambdaQueryWrapper<FrontendStackConfig>()
                .eq(FrontendStackConfig::getIsActive, 1)
                .eq(FrontendStackConfig::getIsDeleted, 0)
                .orderByAsc(FrontendStackConfig::getSortOrder)
        );

        for (FrontendStackConfig config : configs) {
            Map<String, Object> stackConfig = new LinkedHashMap<>();
            stackConfig.put("category", config.getPlatformType());
            stackConfig.put("coreTech", config.getCoreTech());
            if (config.getDescription() != null) {
                stackConfig.put("description", config.getDescription());
            }

            // 查询该技术栈的所有选项
            List<FrontendStackOption> options = frontendStackOptionMapper.selectList(
                new LambdaQueryWrapper<FrontendStackOption>()
                    .eq(FrontendStackOption::getStackId, config.getId())
                    .eq(FrontendStackOption::getIsActive, 1)
                    .eq(FrontendStackOption::getIsDeleted, 0)
                    .orderByAsc(FrontendStackOption::getSortOrder)
            );

            // 按选项类型分组
            Map<String, List<FrontendStackOption>> groupedOptions = options.stream()
                .collect(Collectors.groupingBy(FrontendStackOption::getOptionType, LinkedHashMap::new, Collectors.toList()));

            for (Map.Entry<String, List<FrontendStackOption>> entry : groupedOptions.entrySet()) {
                String optionType = entry.getKey();
                List<FrontendStackOption> optionList = entry.getValue();
                String camelCaseType = toCamelCase(optionType);

                // 特殊处理UI库和状态管理(按框架分类)
                if (optionType.equals("ui_libraries") || optionType.equals("state_management")) {
                    Map<String, List<String>> frameworkMap = new LinkedHashMap<>();
                    for (FrontendStackOption option : optionList) {
                        String framework = option.getFrameworkScope() != null ?
                            option.getFrameworkScope() : "General";
                        frameworkMap.computeIfAbsent(framework, k -> new ArrayList<>())
                            .add(option.getOptionName());
                    }
                    stackConfig.put(camelCaseType, frameworkMap);
                } else if (optionType.startsWith("cross_platform_")) {
                    // 跨平台选项统一放到platforms数组中
                    List<String> platforms = (List<String>) stackConfig.computeIfAbsent("platforms", k -> new ArrayList<>());
                    platforms.addAll(optionList.stream()
                        .map(FrontendStackOption::getOptionName)
                        .collect(Collectors.toList()));
                } else if (optionType.equals("cloud_native_provider") || optionType.equals("cloud_native_features")) {
                    // 云服务相关
                    if (optionType.equals("cloud_native_provider")) {
                        optionList.stream().findFirst().ifPresent(opt ->
                            stackConfig.put("cloudService", opt.getOptionValue()));
                    }
                } else {
                    // 普通选项
                    stackConfig.put(camelCaseType, optionList.stream()
                        .map(FrontendStackOption::getOptionName)
                        .collect(Collectors.toList()));
                }
            }

            result.put(config.getName(), stackConfig);
        }

        return result;
    }

    @Override
    public Map<String, Object> getDatabaseConfig() {
        Map<String, Object> result = new LinkedHashMap<>();

        // 查询所有启用的数据库配置
        List<DatabaseConfig> configs = databaseConfigMapper.selectList(
            new LambdaQueryWrapper<DatabaseConfig>()
                .eq(DatabaseConfig::getIsActive, 1)
                .eq(DatabaseConfig::getIsDeleted, 0)
        );

        for (DatabaseConfig config : configs) {
            Map<String, Object> dbConfig = new LinkedHashMap<>();
            dbConfig.put("category", config.getCategory());
            dbConfig.put("remarks", config.getRemarks());

            // 查询版本
            List<DatabaseVersion> versions = databaseVersionMapper.selectList(
                new LambdaQueryWrapper<DatabaseVersion>()
                    .eq(DatabaseVersion::getDatabaseId, config.getId())
                    .eq(DatabaseVersion::getIsActive, 1)
                    .eq(DatabaseVersion::getIsDeleted, 0)
                    .orderByAsc(DatabaseVersion::getSortOrder)
            );
            dbConfig.put("versions", versions.stream()
                .map(DatabaseVersion::getVersion)
                .collect(Collectors.toList()));

            // 查询ORM框架(按后端语言分类)
            List<DatabaseOrm> orms = databaseOrmMapper.selectList(
                new LambdaQueryWrapper<DatabaseOrm>()
                    .eq(DatabaseOrm::getDatabaseId, config.getId())
                    .eq(DatabaseOrm::getIsActive, 1)
                    .eq(DatabaseOrm::getIsDeleted, 0)
                    .orderByAsc(DatabaseOrm::getSortOrder)
            );
            Map<String, List<String>> ormMap = orms.stream()
                .collect(Collectors.groupingBy(
                    DatabaseOrm::getBackendLanguage,
                    LinkedHashMap::new,
                    Collectors.mapping(DatabaseOrm::getOrmName, Collectors.toList())
                ));
            dbConfig.put("ormFrameworks", ormMap);

            // 查询兼容缓存
            List<DatabaseCache> caches = databaseCacheMapper.selectList(
                new LambdaQueryWrapper<DatabaseCache>()
                    .eq(DatabaseCache::getDatabaseId, config.getId())
                    .eq(DatabaseCache::getIsActive, 1)
                    .eq(DatabaseCache::getIsDeleted, 0)
                    .orderByAsc(DatabaseCache::getSortOrder)
            );
            dbConfig.put("compatibleCaching", caches.stream()
                .map(DatabaseCache::getCacheName)
                .collect(Collectors.toList()));

            // 查询连接池
            List<DatabaseConnectionPool> pools = databaseConnectionPoolMapper.selectList(
                new LambdaQueryWrapper<DatabaseConnectionPool>()
                    .eq(DatabaseConnectionPool::getDatabaseId, config.getId())
                    .eq(DatabaseConnectionPool::getIsActive, 1)
                    .eq(DatabaseConnectionPool::getIsDeleted, 0)
                    .orderByAsc(DatabaseConnectionPool::getSortOrder)
            );
            dbConfig.put("connectionPools", pools.stream()
                .map(DatabaseConnectionPool::getPoolName)
                .collect(Collectors.toList()));

            // 解析默认连接信息JSON
            if (config.getDefaultConnectionJson() != null && !config.getDefaultConnectionJson().isEmpty()) {
                try {
                    Map<String, String> connectionInfo = objectMapper.readValue(
                        config.getDefaultConnectionJson(),
                        new TypeReference<Map<String, String>>() {}
                    );
                    dbConfig.put("defaultConnection", connectionInfo);
                } catch (Exception e) {
                    log.error("解析数据库连接信息JSON失败: {}", config.getName(), e);
                }
            }

            result.put(config.getName(), dbConfig);
        }

        return result;
    }

    /**
     * 将下划线命名转换为驼峰命名
     */
    private String toCamelCase(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }

        StringBuilder result = new StringBuilder();
        boolean capitalizeNext = false;

        for (char c : str.toCharArray()) {
            if (c == '_') {
                capitalizeNext = true;
            } else {
                if (capitalizeNext) {
                    result.append(Character.toUpperCase(c));
                    capitalizeNext = false;
                } else {
                    result.append(c);
                }
            }
        }

        return result.toString();
    }
}