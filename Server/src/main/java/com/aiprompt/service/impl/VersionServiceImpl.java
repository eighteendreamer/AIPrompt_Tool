package com.aiprompt.service.impl;

import com.alibaba.fastjson2.JSON;
import com.aiprompt.constants.Constants;
import com.aiprompt.entity.TechStack;
import com.aiprompt.entity.VersionCache;
import com.aiprompt.exception.BizException;
import com.aiprompt.mapper.TechStackMapper;
import com.aiprompt.mapper.VersionCacheMapper;
import com.aiprompt.service.VersionService;
import com.aiprompt.utils.GitHubApiClient;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * 版本服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VersionServiceImpl implements VersionService {

    private final TechStackMapper techStackMapper;
    private final VersionCacheMapper versionCacheMapper;
    private final GitHubApiClient gitHubApiClient;

    @Override
    public List<String> getTechStackVersions(Long techStackId) {
        log.info("获取技术栈版本列表: techStackId={}", techStackId);

        // 1. 验证技术栈是否存在
        TechStack techStack = techStackMapper.selectById(techStackId);
        if (techStack == null || techStack.getIsDeleted() == 1) {
            log.warn("技术栈不存在: techStackId={}", techStackId);
            throw new BizException("技术栈不存在");
        }

        // 2. GitHub 仓库地址为空，返回默认版本
        if (techStack.getGithubRepo() == null || techStack.getGithubRepo().isEmpty()) {
            log.info("技术栈无 GitHub 仓库，使用默认版本: techStackId={}", techStackId);
            List<String> versions = new ArrayList<>();
            if (techStack.getDefaultVersion() != null) {
                versions.add(techStack.getDefaultVersion());
            }
            return versions;
        }

        // 3. 检查缓存是否有效
        if (!isCacheExpired(techStackId)) {
            VersionCache cache = getVersionCache(techStackId);
            if (cache != null && cache.getVersionList() != null) {
                List<String> versions = JSON.parseArray(cache.getVersionList(), String.class);
                log.info("从缓存获取版本列表: techStackId={}, count={}", techStackId, versions.size());
                return versions;
            }
        }

        // 4. 缓存过期或不存在，调用 GitHub API 获取最新版本
        return refreshVersionCache(techStackId);
    }

    @Override
    public String getLatestVersion(Long techStackId) {
        log.info("获取最新版本号: techStackId={}", techStackId);

        List<String> versions = getTechStackVersions(techStackId);
        return versions.isEmpty() ? null : versions.get(0);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public List<String> refreshVersionCache(Long techStackId) {
        log.info("刷新版本缓存: techStackId={}", techStackId);

        // 1. 验证技术栈是否存在
        TechStack techStack = techStackMapper.selectById(techStackId);
        if (techStack == null || techStack.getIsDeleted() == 1) {
            log.warn("技术栈不存在: techStackId={}", techStackId);
            throw new BizException("技术栈不存在");
        }

        // 2. GitHub 仓库地址为空，使用默认版本
        if (techStack.getGithubRepo() == null || techStack.getGithubRepo().isEmpty()) {
            log.info("技术栈无 GitHub 仓库，使用默认版本: techStackId={}", techStackId);
            List<String> versions = new ArrayList<>();
            if (techStack.getDefaultVersion() != null) {
                versions.add(techStack.getDefaultVersion());
            }
            return versions;
        }

        List<String> versions = new ArrayList<>();
        try {
            // 3. 调用 GitHub API 获取版本列表
            String[] repoParts = techStack.getGithubRepo().split("/");
            if (repoParts.length != 2) {
                log.error("GitHub 仓库地址格式错误: {}", techStack.getGithubRepo());
                throw new BizException("技术栈配置错误");
            }

            String owner = repoParts[0];
            String repo = repoParts[1];

            versions = gitHubApiClient.getReleases(owner, repo);
            log.info("成功获取 GitHub releases: techStackId={}, count={}", techStackId, versions.size());

        } catch (IOException e) {
            log.error("调用 GitHub API 失败: techStackId={}, error={}", techStackId, e.getMessage());
            // 如果 API 调用失败，使用默认版本
            if (techStack.getDefaultVersion() != null) {
                versions.add(techStack.getDefaultVersion());
                log.info("API 调用失败，使用默认版本: techStackId={}", techStackId);
            }
        }

        // 4. 更新或插入版本缓存
        updateVersionCache(techStackId, techStack.getGithubRepo(), versions);

        return versions;
    }

    @Override
    public int clearExpiredCache() {
        log.info("清除过期的版本缓存");

        LambdaQueryWrapper<VersionCache> wrapper = new LambdaQueryWrapper<>();
        wrapper.lt(VersionCache::getExpireTime, LocalDateTime.now())
                .eq(VersionCache::getIsDeleted, Constants.NOT_DELETED);

        int rows = versionCacheMapper.delete(wrapper);
        log.info("清除过期缓存: {} 条", rows);

        return rows;
    }

    @Override
    public boolean isCacheExpired(Long techStackId) {
        if (techStackId == null || techStackId <= 0) {
            return true;
        }

        VersionCache cache = getVersionCache(techStackId);
        if (cache == null) {
            return true;
        }

        // 检查是否过期
        return LocalDateTime.now().isAfter(cache.getExpireTime());
    }

    /**
     * 获取版本缓存
     */
    private VersionCache getVersionCache(Long techStackId) {
        LambdaQueryWrapper<VersionCache> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(VersionCache::getTechStackId, techStackId)
                .eq(VersionCache::getIsDeleted, Constants.NOT_DELETED);

        return versionCacheMapper.selectOne(wrapper);
    }

    /**
     * 更新或插入版本缓存
     */
    private void updateVersionCache(Long techStackId, String githubRepo, List<String> versions) {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime expireTime = now.plusSeconds(Constants.VERSION_CACHE_EXPIRY_MS / 1000);

        VersionCache cache = getVersionCache(techStackId);

        if (cache == null) {
            // 插入新的缓存记录
            cache = VersionCache.builder()
                    .techStackId(techStackId)
                    .githubRepo(githubRepo)
                    .versionList(JSON.toJSONString(versions))
                    .latestVersion(versions.isEmpty() ? null : versions.get(0))
                    .cacheTime(now)
                    .expireTime(expireTime)
                    .isDeleted(Constants.NOT_DELETED)
                    .createTime(now)
                    .updateTime(now)
                    .build();

            int rows = versionCacheMapper.insert(cache);
            log.info("插入版本缓存: techStackId={}, rows={}", techStackId, rows);
        } else {
            // 更新现有缓存记录
            cache.setVersionList(JSON.toJSONString(versions));
            cache.setLatestVersion(versions.isEmpty() ? null : versions.get(0));
            cache.setCacheTime(now);
            cache.setExpireTime(expireTime);
            cache.setUpdateTime(now);

            int rows = versionCacheMapper.updateById(cache);
            log.info("更新版本缓存: techStackId={}, rows={}", techStackId, rows);
        }
    }
}
