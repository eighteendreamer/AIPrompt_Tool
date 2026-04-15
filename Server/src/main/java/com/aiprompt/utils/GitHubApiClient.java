package com.aiprompt.utils;

import com.alibaba.fastjson2.JSON;
import com.alibaba.fastjson2.JSONArray;
import com.alibaba.fastjson2.JSONObject;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Pattern;

/**
 * GitHub API 客户端
 * 用于获取 GitHub 仓库的 Release 信息和版本号
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class GitHubApiClient {

    private static final String GITHUB_API_BASE_URL = "https://api.github.com";
    private static final String GITHUB_RELEASES_ENDPOINT = "/repos/{owner}/{repo}/releases";
    private static final int CONNECT_TIMEOUT_SECONDS = 30;
    private static final int READ_TIMEOUT_SECONDS = 60;

    private final OkHttpClient okHttpClient;

    /**
     * 获取 GitHub 仓库的所有 Release 版本号
     *
     * @param owner 仓库所有者（如 spring-projects）
     * @param repo 仓库名称（如 spring-boot）
     * @return 版本号列表，按最新版本优先排序
     * @throws IOException 网络请求失败
     */
    public List<String> getReleases(String owner, String repo) throws IOException {
        log.debug("获取 GitHub releases: owner={}, repo={}", owner, repo);

        String url = GITHUB_API_BASE_URL + GITHUB_RELEASES_ENDPOINT
                .replace("{owner}", owner)
                .replace("{repo}", repo)
                + "?per_page=100";

        Request request = new Request.Builder()
                .url(url)
                .build();

        List<String> versions = new ArrayList<>();

        try (Response response = okHttpClient.newCall(request).execute()) {
            if (!response.isSuccessful()) {
                log.warn("GitHub API 请求失败: code={}, url={}", response.code(), url);
                throw new IOException("GitHub API 请求失败: " + response.code());
            }

            String body = response.body().string();
            JSONArray releases = JSON.parseArray(body);

            if (releases == null || releases.isEmpty()) {
                log.info("未找到任何 Release: owner={}, repo={}", owner, repo);
                return versions;
            }

            // 提取版本号
            for (int i = 0; i < releases.size(); i++) {
                JSONObject release = releases.getJSONObject(i);
                String tagName = release.getString("tag_name");

                if (tagName != null && !tagName.isEmpty()) {
                    // 清理版本号（移除前缀的 'v'）
                    String version = cleanVersion(tagName);
                    versions.add(version);
                }
            }

            log.info("成功获取 {} 个 Release: owner={}, repo={}", versions.size(), owner, repo);
        }

        // 按版本号排序（假设使用语义版本控制）
        sortVersions(versions);

        return versions;
    }

    /**
     * 获取最新的版本号
     *
     * @param owner 仓库所有者
     * @param repo 仓库名称
     * @return 最新版本号
     * @throws IOException 网络请求失败
     */
    public String getLatestVersion(String owner, String repo) throws IOException {
        List<String> versions = getReleases(owner, repo);
        return versions.isEmpty() ? null : versions.get(0);
    }

    /**
     * 清理版本号
     * 移除前缀的 'v' 或 'V'
     *
     * @param version 原始版本号
     * @return 清理后的版本号
     */
    private String cleanVersion(String version) {
        if (version == null || version.isEmpty()) {
            return version;
        }

        // 移除前缀的 v 或 V
        if (version.startsWith("v") || version.startsWith("V")) {
            return version.substring(1);
        }

        return version;
    }

    /**
     * 排序版本号（语义版本控制）
     * 比较规则: major.minor.patch-prerelease+metadata
     *
     * @param versions 版本号列表
     */
    private void sortVersions(List<String> versions) {
        versions.sort(new Comparator<String>() {
            @Override
            public int compare(String v1, String v2) {
                return compareVersions(v2, v1); // 降序排列（最新版本优先）
            }

            /**
             * 比较两个版本号的大小
             * 返回值: > 0 表示 v1 > v2，< 0 表示 v1 < v2，= 0 表示相等
             */
            private int compareVersions(String v1, String v2) {
                // 提取主版本号、次版本号、补丁版本号
                String[] parts1 = extractVersionParts(v1);
                String[] parts2 = extractVersionParts(v2);

                int major1 = Integer.parseInt(parts1[0]);
                int major2 = Integer.parseInt(parts2[0]);

                if (major1 != major2) {
                    return Integer.compare(major1, major2);
                }

                int minor1 = Integer.parseInt(parts1[1]);
                int minor2 = Integer.parseInt(parts2[1]);

                if (minor1 != minor2) {
                    return Integer.compare(minor1, minor2);
                }

                int patch1 = Integer.parseInt(parts1[2]);
                int patch2 = Integer.parseInt(parts2[2]);

                return Integer.compare(patch1, patch2);
            }

            /**
             * 提取版本号的各部分 [major, minor, patch]
             */
            private String[] extractVersionParts(String version) {
                // 移除 prerelease 和 metadata
                version = version.split("-")[0].split("\\+")[0];

                String[] parts = version.split("\\.");
                String major = parts.length > 0 ? parts[0] : "0";
                String minor = parts.length > 1 ? parts[1] : "0";
                String patch = parts.length > 2 ? parts[2] : "0";

                return new String[]{major, minor, patch};
            }
        });
    }
}
