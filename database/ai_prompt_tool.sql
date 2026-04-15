/*
 Navicat Premium Dump SQL

 Source Server         : WSL_MySQL
 Source Server Type    : MySQL
 Source Server Version : 80044 (8.0.44-0ubuntu0.24.04.1)
 Source Host           : 172.31.142.67:3306
 Source Schema         : ai_prompt_tool

 Target Server Type    : MySQL
 Target Server Version : 80044 (8.0.44-0ubuntu0.24.04.1)
 File Encoding         : 65001

 Date: 03/12/2025 22:09:16
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for ai_model_config
-- ----------------------------
DROP TABLE IF EXISTS `ai_model_config`;
CREATE TABLE `ai_model_config`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `model_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模型名称',
  `base_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'API基础URL',
  `api_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'API密钥',
  `model_identifier` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模型标识符',
  `max_tokens` int NOT NULL DEFAULT 2048 COMMENT '最大token数',
  `temperature` decimal(3, 2) NOT NULL DEFAULT 0.80 COMMENT '温度参数',
  `top_p` decimal(3, 2) NOT NULL DEFAULT 0.90 COMMENT 'top_p参数',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用：0-禁用，1-启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_model_name`(`model_name` ASC) USING BTREE,
  INDEX `idx_is_active`(`is_active` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI模型配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ai_model_config
-- ----------------------------
INSERT INTO `ai_model_config` VALUES (1, 'Qwen/Qwen3-Next-80B-A3B-Instruct', 'https://api-inference.modelscope.cn', 'ms-bbc4272f-3c97-4d6d-914e-2f81c1e7c6c2', 'ZhipuAI/GLM-4.6', 2048, 0.80, 0.90, 1, 0, '2025-12-03 13:05:31', '2025-12-03 19:28:51');

-- ----------------------------
-- Table structure for backend_stack_config
-- ----------------------------
DROP TABLE IF EXISTS `backend_stack_config`;
CREATE TABLE `backend_stack_config`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `language` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '编程语言：Java, Python, Go, Node.js, C# (.NET), PHP',
  `status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '状态描述',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用：0-禁用，1-启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_language`(`language` ASC) USING BTREE,
  INDEX `idx_is_active`(`is_active` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '后端技术栈配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of backend_stack_config
-- ----------------------------
INSERT INTO `backend_stack_config` VALUES (1, 'Java', 'Enterprise Standard', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_config` VALUES (2, 'Python', 'Data Science & AI & Web', 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_config` VALUES (3, 'Go', 'Cloud Native & High Concurrency', 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_config` VALUES (4, 'Node.js', 'Full Stack & Real-time I/O', 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_config` VALUES (5, 'C# (.NET)', 'Enterprise & Cross Platform', 5, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_config` VALUES (6, 'PHP', 'Web Rapid Development', 6, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');

-- ----------------------------
-- Table structure for backend_stack_option
-- ----------------------------
DROP TABLE IF EXISTS `backend_stack_option`;
CREATE TABLE `backend_stack_option`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '选项ID',
  `stack_id` bigint UNSIGNED NOT NULL COMMENT '技术栈ID',
  `option_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '选项类型：versions, core_frameworks, build_tools等',
  `option_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '选项名称',
  `option_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选项值',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_stack_id`(`stack_id` ASC) USING BTREE,
  INDEX `idx_option_type`(`option_type` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_backend_option_stack_id` FOREIGN KEY (`stack_id`) REFERENCES `backend_stack_config` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 140 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '后端技术栈选项表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of backend_stack_option
-- ----------------------------
INSERT INTO `backend_stack_option` VALUES (1, 1, 'versions', 'JDK 17 (LTS - Mainstream)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (2, 1, 'versions', 'JDK 21 (LTS - Recommended)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (3, 1, 'versions', 'JDK 8 (Legacy)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (4, 1, 'core_frameworks', 'Spring Boot 3 (Jakarta EE 10 based)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (5, 1, 'core_frameworks', 'Spring Framework 6', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (6, 1, 'core_frameworks', 'Quarkus (Cloud Native)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (7, 1, 'core_frameworks', 'Micronaut', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (8, 1, 'microservices_registry_config', 'Nacos 2.x', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (9, 1, 'microservices_gateway', 'Spring Cloud Gateway', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (10, 1, 'microservices_circuit_breaker', 'Sentinel', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (11, 1, 'microservices_distributed_transaction', 'Seata', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (12, 1, 'microservices_rpc', 'Dubbo 3', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (13, 1, 'microservices_http_client', 'Spring Cloud OpenFeign', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (14, 1, 'microservices_observability', 'SkyWalking', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (15, 1, 'microservices_observability', 'Micrometer Tracing', 'Spring Cloud Alibaba 2022.x / Spring Cloud', 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (16, 1, 'build_tools', 'Maven 3.9+', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (17, 1, 'build_tools', 'Gradle 8.x', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (18, 1, 'deployment_server', 'Tomcat (Embedded)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (19, 1, 'deployment_server', 'Jetty', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (20, 1, 'deployment_server', 'Undertow', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (21, 1, 'auth_security', 'Spring Security 6', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (22, 1, 'auth_security', 'Sa-Token (Lightweight)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (23, 1, 'auth_security', 'Keycloak (IAM)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (24, 1, 'auth_security', 'JWT (jjwt/java-jwt)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (25, 1, 'messaging_async', 'RabbitMQ', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (26, 1, 'messaging_async', 'RocketMQ (Alibaba ecosystem)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (27, 1, 'messaging_async', 'Kafka', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (28, 1, 'messaging_async', 'Pulsar', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (29, 1, 'api_documentation', 'SpringDoc (OpenAPI 3)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (30, 1, 'api_documentation', 'Knife4j (Enhanced UI)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (31, 2, 'versions', '3.12 (Latest)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (32, 2, 'versions', '3.11 (Performance boost)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (33, 2, 'versions', '3.10', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (34, 2, 'core_frameworks', 'FastAPI (Modern, High Perf)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (35, 2, 'core_frameworks', 'Django 5 (Batteries included)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (36, 2, 'core_frameworks', 'Flask (Microframework)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (37, 2, 'core_frameworks', 'Tornado (Async Legacy)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (38, 2, 'package_env_management', 'Poetry (Modern Standard)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (39, 2, 'package_env_management', 'Conda (Data Science)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (40, 2, 'package_env_management', 'Pipenv', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (41, 2, 'package_env_management', 'uv (Ultra fast, Rust based)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (42, 2, 'package_env_management', 'Hatch', NULL, 5, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (43, 2, 'package_env_management', 'venv (Built-in)', NULL, 6, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (44, 2, 'server_deployment', 'Uvicorn (ASGI)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (45, 2, 'server_deployment', 'Gunicorn (WSGI)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (46, 2, 'server_deployment', 'Hypercorn', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (47, 2, 'data_processing_ai', 'Pandas', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (48, 2, 'data_processing_ai', 'NumPy', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (49, 2, 'data_processing_ai', 'PyTorch', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (50, 2, 'data_processing_ai', 'TensorFlow', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (51, 2, 'data_processing_ai', 'LangChain', NULL, 5, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (52, 2, 'data_processing_ai', 'LlamaIndex', NULL, 6, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (53, 2, 'auth_security', 'PyJWT', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (54, 2, 'auth_security', 'Authlib', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (55, 2, 'auth_security', 'FastAPI Security', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (56, 2, 'auth_security', 'Django Auth System', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (57, 2, 'task_queue_messaging', 'Celery (Standard)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (58, 2, 'task_queue_messaging', 'Dramatiq', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (59, 2, 'task_queue_messaging', 'RabbitMQ', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (60, 2, 'task_queue_messaging', 'Kafka', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (61, 2, 'task_queue_messaging', 'Redis Streams', NULL, 5, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (62, 2, 'microservices', 'Nameko', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (63, 2, 'microservices', 'Dapr (Sidecar pattern)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (64, 2, 'microservices', 'gRPC', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (65, 3, 'versions', '1.22', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (66, 3, 'versions', '1.21', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (67, 3, 'core_frameworks', 'Gin (Most Popular)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (68, 3, 'core_frameworks', 'Echo (Minimalist)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (69, 3, 'core_frameworks', 'Fiber (Express-like, Fast)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (70, 3, 'core_frameworks', 'Go-Zero (Microservice Complete)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (71, 3, 'core_frameworks', 'Kratos (Bilibili Open Source)', NULL, 5, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (72, 3, 'dependency_management', 'Go Modules (Standard)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (73, 3, 'microservices_rpc', 'gRPC (Google Standard)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (74, 3, 'microservices_rpc', 'Go-Micro', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (75, 3, 'microservices_rpc', 'Dubbo-go', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (76, 3, 'orm_database', 'GORM', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (77, 3, 'orm_database', 'Ent', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (78, 3, 'orm_database', 'Sqlx', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (79, 3, 'auth_security', 'Casbin (Authorization)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (80, 3, 'auth_security', 'Golang-jwt', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (81, 3, 'messaging', 'Sarama (Kafka)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (82, 3, 'messaging', 'Amqp (RabbitMQ)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (83, 3, 'messaging', 'NATS (High Perf)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (84, 3, 'api_documentation', 'Swag (Swagger generation)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (85, 3, 'api_documentation', 'Go-Swagger', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (86, 4, 'versions', 'v20 (LTS)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (87, 4, 'versions', 'v22 (Current)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (88, 4, 'versions', 'v18 (Maintenance)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (89, 4, 'core_frameworks', 'NestJS (Enterprise, Angular-like structure)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (90, 4, 'core_frameworks', 'Express (Standard Legacy)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (91, 4, 'core_frameworks', 'Koa (Minimalist)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (92, 4, 'core_frameworks', 'Fastify (High Performance)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (93, 4, 'core_frameworks', 'Hono (For Edge/Serverless)', NULL, 5, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (94, 4, 'runtime', 'Node.js', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (95, 4, 'runtime', 'Bun (All-in-one, Fast)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (96, 4, 'runtime', 'Deno (Secure by default)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (97, 4, 'orm_database', 'Prisma (Modern)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (98, 4, 'orm_database', 'TypeORM', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (99, 4, 'orm_database', 'Mongoose (MongoDB)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (100, 4, 'orm_database', 'Sequelize', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (101, 4, 'auth_security', 'Passport.js', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (102, 4, 'auth_security', 'Lucia Auth', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (103, 4, 'auth_security', 'Clerk', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (104, 4, 'task_messaging', 'BullMQ (Redis based)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (105, 4, 'task_messaging', 'KafkaJS', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (106, 4, 'task_messaging', 'Amqplib', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (107, 4, 'deployment', 'PM2 (Process Manager)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (108, 4, 'deployment', 'Docker', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (109, 5, 'versions', '.NET 8 (LTS)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (110, 5, 'versions', '.NET 9 (Preview)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (111, 5, 'versions', '.NET 6 (LTS)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (112, 5, 'core_frameworks', 'ASP.NET Core Web API', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (113, 5, 'core_frameworks', 'Blazor (Full stack C#)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (114, 5, 'orm_database', 'Entity Framework Core (EF Core)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (115, 5, 'orm_database', 'Dapper (Micro-ORM)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (116, 5, 'microservices', 'Steeltoe', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (117, 5, 'microservices', 'Dapr', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (118, 5, 'microservices', 'Ocelot (Gateway)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (119, 5, 'microservices', 'MassTransit (Message Bus)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (120, 5, 'auth_security', 'IdentityServer', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (121, 5, 'auth_security', 'ASP.NET Core Identity', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (122, 5, 'build_package', 'NuGet', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (123, 5, 'build_package', 'MSBuild', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (124, 5, 'build_package', 'dotnet CLI', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (125, 5, 'api_documentation', 'Swashbuckle (Swagger)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (126, 6, 'versions', '8.3', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (127, 6, 'versions', '8.2', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (128, 6, 'versions', '8.1', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (129, 6, 'core_frameworks', 'Laravel 11 (The Standard)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (130, 6, 'core_frameworks', 'Symfony (Enterprise)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (131, 6, 'core_frameworks', 'Hyperf (High Perf Microservices, Swoole based)', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (132, 6, 'core_frameworks', 'ThinkPHP (Domestic Popular)', NULL, 4, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (133, 6, 'runtime_extensions', 'PHP-FPM', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (134, 6, 'runtime_extensions', 'Swoole (Async I/O)', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (135, 6, 'runtime_extensions', 'OpenSwoole', NULL, 3, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (136, 6, 'dependency_management', 'Composer', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (137, 6, 'auth_security', 'Laravel Passport/Sanctum', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (138, 6, 'messaging', 'Laravel Horizon (Redis)', NULL, 1, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');
INSERT INTO `backend_stack_option` VALUES (139, 6, 'messaging', 'RabbitMQ', NULL, 2, 1, 0, '2025-12-03 13:05:33', '2025-12-03 13:05:33');

-- ----------------------------
-- Table structure for database_cache
-- ----------------------------
DROP TABLE IF EXISTS `database_cache`;
CREATE TABLE `database_cache`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '缓存ID',
  `database_id` bigint UNSIGNED NOT NULL COMMENT '数据库ID',
  `cache_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '缓存名称：Redis, Memcached等',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '缓存描述',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_database_id`(`database_id` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_database_cache_database_id` FOREIGN KEY (`database_id`) REFERENCES `database_config` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '数据库兼容缓存表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of database_cache
-- ----------------------------
INSERT INTO `database_cache` VALUES (1, 1, 'Redis', NULL, 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (2, 1, 'Memcached', NULL, 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (3, 2, 'Redis', NULL, 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (4, 2, 'Varnish', NULL, 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (5, 3, 'Redis', NULL, 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (6, 3, 'Oracle Coherence', NULL, 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (7, 4, 'Redis (often used for session/hot data)', '热数据缓存', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (8, 4, 'Integrated Memory Cache', '集成内存缓存', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (9, 5, 'N/A (It IS the cache)', 'Redis本身就是缓存', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (10, 6, 'Redis', NULL, 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (11, 6, 'NCache', NULL, 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (12, 7, 'Redis (Result caching)', '结果缓存', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_cache` VALUES (13, 7, 'Filesystem Cache (OS level)', '文件系统缓存', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');

-- ----------------------------
-- Table structure for database_config
-- ----------------------------
DROP TABLE IF EXISTS `database_config`;
CREATE TABLE `database_config`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据库名称：MySQL, PostgreSQL, Oracle, MongoDB, Redis等',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类：Relational, NoSQL, Search Engine等',
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '数据库使用备注和建议',
  `default_connection_json` json NULL COMMENT '默认连接信息（JSON格式）',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用：0-禁用，1-启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name` ASC) USING BTREE,
  INDEX `idx_category`(`category` ASC) USING BTREE,
  INDEX `idx_is_active`(`is_active` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '数据库配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of database_config
-- ----------------------------
INSERT INTO `database_config` VALUES (1, 'MySQL', 'Relational (RDBMS)', 'Web开发首选。8.0版本性能大幅提升，默认字符集改为utf8mb4', '{\"user\": \"root\", \"address\": \"localhost:3306\", \"password\": \"password\", \"defaultSchema\": \"mysql / sys\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 19:46:17');
INSERT INTO `database_config` VALUES (2, 'PostgreSQL', 'Relational (RDBMS)', '最先进的开源数据库，对复杂SQL、JSON数据和地理信息支持极好。高并发场景强烈建议搭配 PgBouncer', '{\"user\": \"postgres\", \"address\": \"localhost:5432\", \"password\": \"Often set during installation script, or empty for local socket trust\", \"defaultSchema\": \"public\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_config` VALUES (3, 'Oracle', 'Relational (RDBMS)', '企业级霸主，强大的PL/SQL，极其稳定的RAC集群。去IOE浪潮下部分场景正被MySQL/PG替代', '{\"user\": \"sys as sysdba / system\", \"address\": \"localhost:1521\", \"password\": \"Set during installation\", \"defaultSchema\": \"Users map to Schemas\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_config` VALUES (4, 'MongoDB', 'NoSQL (Document)', '最流行的文档数据库，BSON格式存储，Schema-less 适合快速迭代。分片集群（Sharding）是其处理海量数据的核心能力', '{\"user\": \"None (Default is no auth)\", \"address\": \"localhost:27017\", \"password\": \"None (unless security enabled)\", \"defaultSchema\": \"test\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_config` VALUES (5, 'Redis', 'NoSQL (Key-Value / In-Memory)', '单线程高性能（6.0后引入多线程IO）。不仅仅是缓存，也常用于分布式锁、消息队列、排行榜、地理位置计算', '{\"user\": \"default (ACLs in v6+) or None\", \"address\": \"localhost:6379\", \"password\": \"None by default (requirepass in config)\", \"defaultSchema\": \"0 (Database index 0-15)\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_config` VALUES (6, 'SQL Server', 'Relational (RDBMS)', '微软技术栈核心，工具链（SSMS）体验极佳，T-SQL功能强大。现在对Linux和容器的支持已经非常成熟', '{\"user\": \"sa (System Administrator)\", \"address\": \"localhost:1433\", \"password\": \"Strong password required at install\", \"defaultSchema\": \"dbo\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_config` VALUES (7, 'Elasticsearch', 'Search Engine / NoSQL', '基于Lucene。全文检索、日志分析（ELK Stack）的标准。不建议作为主要的数据持久化存储（可能会丢数据），通常配合MySQL使用', '{\"user\": \"elastic\", \"address\": \"localhost:9200\", \"password\": \"Generated on first startup (v8+ security enabled by default)\", \"defaultSchema\": \"Index (Concepts like Tables)\"}', 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');

-- ----------------------------
-- Table structure for database_connection_pool
-- ----------------------------
DROP TABLE IF EXISTS `database_connection_pool`;
CREATE TABLE `database_connection_pool`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '连接池ID',
  `database_id` bigint UNSIGNED NOT NULL COMMENT '数据库ID',
  `pool_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '连接池名称',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '连接池描述',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_database_id`(`database_id` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_database_connection_pool_database_id` FOREIGN KEY (`database_id`) REFERENCES `database_config` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '数据库连接池配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of database_connection_pool
-- ----------------------------
INSERT INTO `database_connection_pool` VALUES (1, 1, 'HikariCP (Java - Spring Boot Default)', 'Java默认连接池', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (2, 1, 'Druid (Java - Alibaba, with monitoring)', '阿里开源，带监控功能', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (3, 1, 'C3P0 (Legacy)', '遗留方案', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (4, 1, 'SQLAlchemy QueuePool (Python)', 'Python连接池', 4, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (5, 2, 'PgBouncer (Server-side proxy, Critical for high concurrency)', '服务端代理，高并发必须', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (6, 2, 'HikariCP (Client-side)', '客户端连接池', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (7, 2, 'Odyssey (Server-side multi-threaded)', '服务端多线程', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (8, 3, 'Oracle UCP (Universal Connection Pool)', 'Oracle官方连接池', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (9, 3, 'HikariCP', 'Java通用连接池', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (10, 3, 'Druid (Supports Oracle monitoring)', '支持Oracle监控', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (11, 4, 'Built-in Driver Pools (Most drivers handle pooling automatically)', '驱动内置连接池', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (12, 4, 'Mongos (Router process in Sharded clusters)', '分片集群路由', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (13, 5, 'JedisPool (Java)', 'Java连接池', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (14, 5, 'Lettuce Connection Pooling', 'Lettuce连接池', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (15, 5, 'redis-py ConnectionPool', 'Python连接池', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (16, 6, 'ADO.NET Connection Pooling (Native)', '.NET原生连接池', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (17, 6, 'HikariCP (If using Java)', 'Java方案', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (18, 7, 'RestClient Low Level (Java)', 'Java低级REST客户端', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_connection_pool` VALUES (19, 7, 'Official Client internal pooling', '官方客户端内置连接池', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');

-- ----------------------------
-- Table structure for database_orm
-- ----------------------------
DROP TABLE IF EXISTS `database_orm`;
CREATE TABLE `database_orm`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `database_id` bigint UNSIGNED NOT NULL COMMENT '数据库ID',
  `backend_language` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '后端语言：Java, Python, Go, Node.js, .NET等',
  `orm_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ORM框架名称',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_database_id`(`database_id` ASC) USING BTREE,
  INDEX `idx_backend_language`(`backend_language` ASC) USING BTREE,
  INDEX `idx_database_lang`(`database_id` ASC, `backend_language` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_database_orm_database_id` FOREIGN KEY (`database_id`) REFERENCES `database_config` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '数据库ORM框架配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of database_orm
-- ----------------------------
INSERT INTO `database_orm` VALUES (1, 1, 'Java', 'MyBatis', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (2, 1, 'Java', 'MyBatis-Plus', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (3, 1, 'Java', 'Hibernate', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (4, 1, 'Java', 'Spring Data JPA', 4, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (5, 1, 'Python', 'SQLAlchemy', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (6, 1, 'Python', 'Django ORM', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (7, 1, 'Python', 'Tortoise ORM', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (8, 1, 'Go', 'GORM', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (9, 1, 'Go', 'Ent', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (10, 1, 'Node.js', 'Sequelize', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (11, 1, 'Node.js', 'TypeORM', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (12, 1, 'Node.js', 'Prisma', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (13, 2, 'Python', 'SQLAlchemy', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (14, 2, 'Python', 'Django ORM', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (15, 2, 'Python', 'Psycopg 3', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (16, 2, 'Java', 'Hibernate', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (17, 2, 'Java', 'JOOQ', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (18, 2, 'Go', 'GORM', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (19, 2, 'Go', 'pgx', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (20, 2, 'Node.js', 'Prisma', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (21, 2, 'Node.js', 'Knex.js', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (22, 3, 'Java', 'Hibernate', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (23, 3, 'Java', 'MyBatis', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (24, 3, 'Python', 'SQLAlchemy', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (25, 3, 'Python', 'cx_Oracle', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (26, 3, '.NET', 'Entity Framework', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (27, 3, '.NET', 'Dapper', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (28, 4, 'Node.js', 'Mongoose', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (29, 4, 'Node.js', 'Typegoose', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (30, 4, 'Python', 'MongoEngine', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (31, 4, 'Python', 'PyMongo', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (32, 4, 'Java', 'Spring Data MongoDB', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (33, 4, 'Java', 'Morphia', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (34, 4, 'Go', 'Official Mongo Driver', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (35, 5, 'Python', 'redis-py', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (36, 5, 'Python', 'Walrus', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (37, 5, 'Java', 'Jedis', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (38, 5, 'Java', 'Lettuce', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (39, 5, 'Java', 'Redisson', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (40, 5, 'Node.js', 'ioredis', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (41, 5, 'Node.js', 'node-redis', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (42, 6, '.NET/C#', 'Entity Framework Core', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (43, 6, '.NET/C#', 'Dapper', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (44, 6, '.NET/C#', 'NHibernate', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (45, 6, 'Java', 'Hibernate', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (46, 6, 'Python', 'SQLAlchemy', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (47, 6, 'Python', 'pyodbc', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (48, 7, 'Java', 'Spring Data Elasticsearch', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (49, 7, 'Python', 'elasticsearch-dsl', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_orm` VALUES (50, 7, 'Node.js', 'Official Client', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');

-- ----------------------------
-- Table structure for database_version
-- ----------------------------
DROP TABLE IF EXISTS `database_version`;
CREATE TABLE `database_version`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '版本ID',
  `database_id` bigint UNSIGNED NOT NULL COMMENT '数据库ID',
  `version` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '版本号，例如：8.0 (LTS), 5.7 (EOL)',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_database_version`(`database_id` ASC, `version` ASC) USING BTREE,
  INDEX `idx_database_id`(`database_id` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_database_version_database_id` FOREIGN KEY (`database_id`) REFERENCES `database_config` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '数据库版本表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of database_version
-- ----------------------------
INSERT INTO `database_version` VALUES (1, 1, '8.0 (LTS)', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (2, 1, '5.7 (EOL)', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (3, 1, '8.4 (LTS)', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (4, 2, '16 (Stable)', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (5, 2, '15', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (6, 2, '14', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (7, 2, '13', 4, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (8, 3, '19c (LTS)', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (9, 3, '21c', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (10, 3, '23c (AI Vector)', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (11, 4, '7.0', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (12, 4, '6.0', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (13, 4, '5.0', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (14, 4, '4.4', 4, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (15, 5, '7.2', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (16, 5, '7.0', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (17, 5, '6.2', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (18, 6, '2022', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (19, 6, '2019', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (20, 6, '2017', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (21, 7, '8.x', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `database_version` VALUES (22, 7, '7.17', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');

-- ----------------------------
-- Table structure for frontend_stack_config
-- ----------------------------
DROP TABLE IF EXISTS `frontend_stack_config`;
CREATE TABLE `frontend_stack_config`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `platform_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '平台类型：web_development, mini_program_development',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '技术栈名称：Web/H5, uni-app, Taro等',
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '状态：Mainstream/Active, Official/Fundamental等',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '描述',
  `core_tech` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '核心技术',
  `language` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '支持的语言',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用：0-禁用，1-启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_platform_name`(`platform_type` ASC, `name` ASC) USING BTREE,
  INDEX `idx_platform_type`(`platform_type` ASC) USING BTREE,
  INDEX `idx_is_active`(`is_active` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '前端技术栈配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of frontend_stack_config
-- ----------------------------
INSERT INTO `frontend_stack_config` VALUES (1, 'web_development', 'Web/H5', 'Mainstream / Active', 'Web / Mobile H5 Development', 'Vue 3 / React 18 / Angular', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_config` VALUES (2, 'mini_program_development', 'uni-app', 'Mainstream / Active', 'Vue.js syntax, write once, run everywhere.', 'Vue 2 / Vue 3', 'JavaScript / TypeScript', 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_config` VALUES (3, 'mini_program_development', 'Taro', 'Mainstream / Active', 'Multi-terminal development solution by JD.com, supports React/Vue.', 'React / Vue 3 / Vue 2 / Preact', 'TypeScript (First-class support) / JavaScript', 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_config` VALUES (4, 'mini_program_development', 'WeChat Native', 'Official / Fundamental', 'The standard development mode provided by Tencent.', 'MINA Framework', 'WXML, WXSS, JavaScript / TypeScript', 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_config` VALUES (5, 'mini_program_development', 'Mpx', 'Active / Niche but Powerful', 'An enhanced mini-program framework by Didi, focuses on performance and developer experience.', 'Enhanced Native Syntax (Vue-like)', 'JavaScript / TypeScript', 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_config` VALUES (6, 'mini_program_development', 'mpvue', 'Deprecated / EOL', 'Vue 2 based framework by Meituan. No longer maintained.', 'Vue 2', 'JavaScript', 6, 0, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_config` VALUES (7, 'mini_program_development', 'Tina.js', 'Legacy / Niche', 'Lightweight framework based on Redux/Flux pattern.', 'Native-like', 'JavaScript', 7, 0, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');

-- ----------------------------
-- Table structure for frontend_stack_option
-- ----------------------------
DROP TABLE IF EXISTS `frontend_stack_option`;
CREATE TABLE `frontend_stack_option`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '选项ID',
  `stack_id` bigint UNSIGNED NOT NULL COMMENT '技术栈ID',
  `option_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '选项类型：build_tools, ui_libraries, state_management等',
  `option_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '选项名称',
  `option_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选项值',
  `framework_scope` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '适用框架范围，NULL表示通用',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_stack_id`(`stack_id` ASC) USING BTREE,
  INDEX `idx_option_type`(`option_type` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_frontend_option_stack_id` FOREIGN KEY (`stack_id`) REFERENCES `frontend_stack_config` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 195 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '前端技术栈选项表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of frontend_stack_option
-- ----------------------------
INSERT INTO `frontend_stack_option` VALUES (1, 1, 'core_frameworks', 'Vue 3 (Composition API)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (2, 1, 'core_frameworks', 'React 18 (Hooks, Server Components)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (3, 1, 'core_frameworks', 'Angular (Latest)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (4, 1, 'core_frameworks', 'Svelte', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (5, 1, 'core_frameworks', 'SolidJS', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (6, 1, 'build_tools', 'Vite (Rollup based)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (7, 1, 'build_tools', 'Webpack 5', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (8, 1, 'build_tools', 'Rspack (Rust based, Webpack compatible)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (9, 1, 'build_tools', 'Esbuild', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (10, 1, 'build_tools', 'Rollup', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (11, 1, 'build_tools', 'Parcel', NULL, NULL, 6, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (12, 1, 'package_managers', 'npm', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (13, 1, 'package_managers', 'yarn', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (14, 1, 'package_managers', 'pnpm (Recommended)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (15, 1, 'package_managers', 'bun', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (16, 1, 'node_environments', '16.x (Maintenance)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (17, 1, 'node_environments', '18.x (Active LTS)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (18, 1, 'node_environments', '20.x (Active LTS)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (19, 1, 'node_environments', '22.x (Current)', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (20, 1, 'monorepo_tools', 'Turborepo', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (21, 1, 'monorepo_tools', 'Nx', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (22, 1, 'monorepo_tools', 'Lerna', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (23, 1, 'monorepo_tools', 'pnpm workspaces', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (24, 1, 'css_preprocessors', 'Sass/SCSS', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (25, 1, 'css_preprocessors', 'Less', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (26, 1, 'css_preprocessors', 'Stylus', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (27, 1, 'css_methodologies', 'CSS Modules', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (28, 1, 'css_methodologies', 'CSS-in-JS (styled-components, emotion)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (29, 1, 'css_methodologies', 'Utility-first (Tailwind CSS, UnoCSS)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (30, 1, 'css_methodologies', 'Zero-runtime CSS-in-JS (Vanilla Extract)', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (31, 1, 'css_layout', 'Flexbox', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (32, 1, 'css_layout', 'Grid', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (33, 1, 'css_layout', 'Multi-column', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (34, 1, 'css_layout', 'Responsive (rem/vw/container queries)', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (35, 1, 'css_animation', 'CSS Keyframes', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (36, 1, 'css_animation', 'Web Animations API', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (37, 1, 'css_animation', 'Framer Motion', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (38, 1, 'css_animation', 'GSAP', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (39, 1, 'ui_libraries', 'Element Plus', NULL, 'Vue', 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (40, 1, 'ui_libraries', 'Naive UI', NULL, 'Vue', 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (41, 1, 'ui_libraries', 'Ant Design Vue', NULL, 'Vue', 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (42, 1, 'ui_libraries', 'Arco Design Vue', NULL, 'Vue', 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (43, 1, 'ui_libraries', 'Vant (Mobile)', NULL, 'Vue', 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (44, 1, 'ui_libraries', 'Ant Design', NULL, 'React', 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (45, 1, 'ui_libraries', 'MUI (Material UI)', NULL, 'React', 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (46, 1, 'ui_libraries', 'Arco Design', NULL, 'React', 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (47, 1, 'ui_libraries', 'Shadcn/ui (Headless+Tailwind)', NULL, 'React', 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (48, 1, 'ui_libraries', 'Chakra UI', NULL, 'React', 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (49, 1, 'state_management', 'Pinia (Standard)', NULL, 'Vue', 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (50, 1, 'state_management', 'Vuex 4 (Legacy)', NULL, 'Vue', 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (51, 1, 'state_management', 'Redux Toolkit', NULL, 'React', 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (52, 1, 'state_management', 'Zustand', NULL, 'React', 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (53, 1, 'state_management', 'Jotai', NULL, 'React', 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (54, 1, 'state_management', 'Recoil', NULL, 'React', 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (55, 1, 'state_management', 'MobX', NULL, 'React', 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (56, 1, 'routing', 'Vue Router', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (57, 1, 'routing', 'React Router 6', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (58, 1, 'routing', 'TanStack Router', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (59, 1, 'ssr_ssg_frameworks', 'Next.js (React)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (60, 1, 'ssr_ssg_frameworks', 'Nuxt.js (Vue)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (61, 1, 'ssr_ssg_frameworks', 'Remix', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (62, 1, 'ssr_ssg_frameworks', 'Astro', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (63, 1, 'micro_frontends', 'qiankun', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (64, 1, 'micro_frontends', 'MicroApp', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (65, 1, 'micro_frontends', 'Module Federation (Webpack 5)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (66, 1, 'micro_frontends', 'Wujie', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (67, 1, 'network_protocols', 'HTTP/1.1', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (68, 1, 'network_protocols', 'HTTP/2', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (69, 1, 'network_protocols', 'RESTful', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (70, 1, 'network_protocols', 'WebSocket', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (71, 1, 'network_protocols', 'SSE (Server-Sent Events)', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (72, 1, 'network_protocols', 'gRPC-Web', NULL, NULL, 6, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (73, 1, 'network_libraries', 'Axios', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (74, 1, 'network_libraries', 'Fetch API', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (75, 1, 'network_libraries', 'Ky', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (76, 1, 'network_libraries', 'TanStack Query (React Query)', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (77, 1, 'network_libraries', 'SWR', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (78, 1, 'testing_qa', 'Jest', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (79, 1, 'testing_qa', 'Vitest', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (80, 1, 'testing_qa', 'Cypress', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (81, 1, 'testing_qa', 'Playwright', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (82, 1, 'testing_qa', 'ESLint', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (83, 1, 'testing_qa', 'Prettier', NULL, NULL, 6, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (84, 1, 'testing_qa', 'Husky', NULL, NULL, 7, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (85, 2, 'build_tools', 'Vite (Vue 3)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (86, 2, 'build_tools', 'Webpack (Vue 2)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (87, 2, 'css_solutions', 'Sass/Less', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (88, 2, 'css_solutions', 'Tailwind CSS (via plugins)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (89, 2, 'css_solutions', 'UnoCSS', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (90, 2, 'css_units', 'rpx (Responsive Pixel)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (91, 2, 'ui_libraries', 'uni-ui (Official)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (92, 2, 'ui_libraries', 'uView UI 2.0', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (93, 2, 'ui_libraries', 'ThorUI', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (94, 2, 'ui_libraries', 'FirstUI', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (95, 2, 'state_management', 'Pinia', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (96, 2, 'state_management', 'Vuex', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (97, 2, 'cross_platform_miniprogram', 'WeChat', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (98, 2, 'cross_platform_miniprogram', 'Alipay', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (99, 2, 'cross_platform_miniprogram', 'Baidu', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (100, 2, 'cross_platform_miniprogram', 'ByteDance', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (101, 2, 'cross_platform_miniprogram', 'QQ', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (102, 2, 'cross_platform_miniprogram', 'DingTalk', NULL, NULL, 6, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (103, 2, 'cross_platform_miniprogram', 'Kuaishou', NULL, NULL, 7, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (104, 2, 'cross_platform_miniprogram', 'JD', NULL, NULL, 8, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (105, 2, 'cross_platform_miniprogram', '360', NULL, NULL, 9, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (106, 2, 'cross_platform_app', '5+ App (Hybrid)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (107, 2, 'cross_platform_app', 'uni-app x (UTS, Native Rendering)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (108, 2, 'cross_platform_web', 'H5 (SPA/MPA)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (109, 2, 'cross_platform_desktop', 'Electron', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (110, 2, 'cross_platform_quick_app', 'Huawei', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (111, 2, 'cross_platform_quick_app', 'Xiaomi', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (112, 2, 'cross_platform_quick_app', 'Oppo', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (113, 2, 'cross_platform_quick_app', 'Vivo', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (114, 2, 'cloud_native_provider', 'Aliyun', 'uniCloud', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (115, 2, 'cloud_native_provider', 'Tencent Cloud', 'uniCloud', NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (116, 2, 'cloud_native_features', 'Cloud Functions', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (117, 2, 'cloud_native_features', 'Cloud Database (JQL)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (118, 2, 'cloud_native_features', 'uni-id', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (119, 2, 'cloud_native_features', 'Schema2Code', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (120, 2, 'network_libraries', 'luch-request', 'uni.request', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (121, 2, 'network_libraries', 'flyio', 'uni.request', NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (122, 2, 'unique_features', 'Conditional Compilation (#ifdef)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (123, 2, 'unique_features', 'Easycom (Auto component import)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (124, 2, 'unique_features', 'NVue (Weex based native render)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (125, 3, 'build_tools', 'Webpack 5', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (126, 3, 'build_tools', 'Vite (Experimental)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (127, 3, 'build_tools', 'Rspack', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (128, 3, 'css_solutions', 'Sass/Less', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (129, 3, 'css_solutions', 'CSS Modules', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (130, 3, 'css_solutions', 'Tailwind CSS (via Weapp-Tailwind)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (131, 3, 'css_units', 'pxTransform (auto convert px to rpx)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (132, 3, 'ui_libraries', 'Taro UI', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (133, 3, 'ui_libraries', 'NutUI (JD Style)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (134, 3, 'ui_libraries', 'Vant Weapp (via wrapping)', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (135, 3, 'state_management', 'Redux', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (136, 3, 'state_management', 'MobX', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (137, 3, 'state_management', 'Zustand', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (138, 3, 'state_management', 'Recoil', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (139, 3, 'state_management', 'Pinia (Vue)', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (140, 3, 'cross_platform_miniprogram', 'WeChat', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (141, 3, 'cross_platform_miniprogram', 'Alipay', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (142, 3, 'cross_platform_miniprogram', 'Baidu', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (143, 3, 'cross_platform_miniprogram', 'ByteDance', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (144, 3, 'cross_platform_miniprogram', 'QQ', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (145, 3, 'cross_platform_miniprogram', 'JD', NULL, NULL, 6, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (146, 3, 'cross_platform_miniprogram', 'DingTalk', NULL, NULL, 7, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (147, 3, 'cross_platform_miniprogram', 'Enterprise WeChat', NULL, NULL, 8, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (148, 3, 'cross_platform_app', 'React Native (Taro RN)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (149, 3, 'cross_platform_app', 'HarmonyOS (OpenHarmony)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (150, 3, 'cross_platform_web', 'H5', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (151, 3, 'cloud_native_features', 'Integrates with WeChat Cloud', 'Taro Cloud', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (152, 3, 'cloud_native_features', 'Tencent Cloud Base', 'Taro Cloud', NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (153, 3, 'network_libraries', 'Axios', 'Taro.request', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (154, 3, 'network_libraries', 'Taro-Request', 'Taro.request', NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (155, 3, 'unique_features', 'Runtime adapter architecture', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (156, 3, 'unique_features', 'Complete React/Vue ecosystem support', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (157, 3, 'unique_features', 'Plugin system', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (158, 3, 'unique_features', 'JSX support in Mini Programs', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (159, 4, 'build_tools', 'WeChat DevTools (Proprietary)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (160, 4, 'build_tools', 'Gulp (Custom workflow)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (161, 4, 'css_solutions', 'WXSS', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (162, 4, 'css_units', 'rpx', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (163, 4, 'ui_libraries', 'WeUI', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (164, 4, 'ui_libraries', 'TDesign', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (165, 4, 'ui_libraries', 'Vant Weapp', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (166, 4, 'state_management', 'MobX-miniprogram', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (167, 4, 'state_management', 'Westore', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (168, 4, 'cloud_native_features', 'Cloud Functions', 'WeChat Cloud Development', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (169, 4, 'cloud_native_features', 'Cloud Database (NoSQL)', 'WeChat Cloud Development', NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (170, 4, 'cloud_native_features', 'Cloud Storage', 'WeChat Cloud Development', NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (171, 4, 'cloud_native_features', 'Cloud Call', 'WeChat Cloud Development', NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (172, 4, 'network_protocols', 'HTTPS', 'wx.request', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (173, 4, 'network_protocols', 'WSS', 'wx.request', NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (174, 4, 'unique_features', 'WXS (Scripting language for WXML)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (175, 4, 'unique_features', 'Skyline Rendering Engine (New, High Performance)', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (176, 4, 'unique_features', 'Subpackages', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (177, 4, 'unique_features', 'Worker Threads', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (178, 5, 'build_tools', 'Webpack', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (179, 5, 'css_solutions', 'Stylus', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (180, 5, 'css_solutions', 'Sass', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (181, 5, 'css_solutions', 'Less', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (182, 5, 'cross_platform_miniprogram', 'WeChat', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (183, 5, 'cross_platform_miniprogram', 'Alipay', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (184, 5, 'cross_platform_miniprogram', 'Baidu', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (185, 5, 'cross_platform_miniprogram', 'ByteDance', NULL, NULL, 4, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (186, 5, 'cross_platform_miniprogram', 'QQ', NULL, NULL, 5, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (187, 5, 'cross_platform_miniprogram', 'JD', NULL, NULL, 6, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (188, 5, 'cross_platform_web', 'H5', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (189, 5, 'unique_features', 'Reactive Data Binding (MobX based)', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (190, 5, 'unique_features', 'Deep optimization for native performance', NULL, NULL, 2, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (191, 5, 'unique_features', 'Migrate native apps easily', NULL, NULL, 3, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (192, 6, 'build_tools', 'Webpack 3/4', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (193, 6, 'recommendation', 'Do not use for new projects', 'Migrate to uni-app', NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');
INSERT INTO `frontend_stack_option` VALUES (194, 7, 'recommendation', 'Mainly for small, simple legacy projects', NULL, NULL, 1, 1, 0, '2025-12-03 13:05:32', '2025-12-03 13:05:32');

-- ----------------------------
-- Table structure for generation_history
-- ----------------------------
DROP TABLE IF EXISTS `generation_history`;
CREATE TABLE `generation_history`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '历史记录ID',
  `user_id` bigint UNSIGNED NOT NULL COMMENT '用户ID',
  `project_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '项目名称',
  `project_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '项目功能描述',
  `tech_stack_ids` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '选择的技术栈ID列表（逗号分隔）',
  `tech_stack_info` json NULL COMMENT '技术栈详细信息（JSON格式）',
  `include_ddl` tinyint NOT NULL DEFAULT 0 COMMENT '是否生成DDL：0-否，1-是',
  `include_api_doc` tinyint NOT NULL DEFAULT 0 COMMENT '是否生成API文档：0-否，1-是',
  `prompt_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '生成的提示词内容',
  `ddl_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '生成的DDL内容',
  `api_doc_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '生成的API文档内容',
  `generation_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '生成状态：pending-待生成，processing-生成中，success-成功，failed-失败',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '错误信息',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_project_name`(`project_name` ASC) USING BTREE,
  INDEX `idx_generation_status`(`generation_status` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_user_create`(`user_id` ASC, `create_time` ASC) USING BTREE,
  CONSTRAINT `fk_generation_history_user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1996180096553648130 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '项目生成历史表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of generation_history
-- ----------------------------
INSERT INTO `generation_history` VALUES (1996152462004199425, 1995800948647686146, 'demo', 'scs', '后端: Java + Spring Boot 3 (Jakarta EE 10 based); 前端: Vue 3 (Composition API); 数据库: MySQL 8.0 (LTS)', NULL, 0, 0, '## 角色设定\r\n你是一位资深的全栈架构师和技术专家，精通各类编程语言、框架和最佳实践。你的任务是根据用户提供的项目配置信息，生成完整、规范、可直接使用的项目代码结构。\r\n\r\n## 核心要求\r\n1. **代码质量**：遵循业界最佳实践，代码规范、注释清晰\r\n2. **项目结构**：层次分明，模块化设计，易于维护和扩展\r\n3. **配置完整**：包含所有必要的配置文件（如 pom.xml、package.json、application.yml 等）\r\n4. **文档齐全**：提供 README.md、环境搭建指南、部署说明\r\n5. **技术栈匹配**：严格按照用户指定的技术栈生成代码\r\n\r\n---\r\n\r\n## 项目配置信息\r\n\r\n>>> 角色设定：资深架构师。请根据以下配置生成项目结构代码。\n\n【1. 全局描述】\nscs\n\n【2. 后端 (Java)】\n- Name: demo\n- Framework: Spring Boot 3 (Jakarta EE 10 based)\n- Build: Maven 3.9+\n- Env: JDK 21 (LTS - Recommended)\n\n【3. 前端】\n- Type: Web/H5\n- Name: dem\n- Framework: Vue 3 (Composition API)\n- Build Tool: Vite (Rollup based)\n- Package Manager: pnpm (Recommended)\n- Node Env: 20.x (Active LTS)\n- UI: Element Plus\n\n【4. 数据库】\n- Type: MySQL 8.0 (LTS)\n- ORM: MyBatis\n- Desc: \n\n\r\n\r\n---\r\n\r\n## 生成内容要求\r\n\r\n### 1. 项目目录结构\r\n请提供完整的目录树结构，包括：\r\n- 源代码目录（src/main、src/test）\r\n- 配置文件目录（config、resources）\r\n- 静态资源目录（static、assets）\r\n- 文档目录（docs）\r\n- 脚本目录（scripts）\r\n\r\n**输出格式示例：**\r\n```\r\nproject-name/\r\n├── src/\r\n│   ├── main/\r\n│   │   ├── java/com/example/\r\n│   │   │   ├── controller/\r\n│   │   │   ├── service/\r\n│   │   │   ├── repository/\r\n│   │   │   ├── entity/\r\n│   │   │   ├── dto/\r\n│   │   │   ├── config/\r\n│   │   │   └── Application.java\r\n│   │   └── resources/\r\n│   │       ├── application.yml\r\n│   │       ├── application-dev.yml\r\n│   │       └── logback-spring.xml\r\n│   └── test/\r\n├── docs/\r\n├── scripts/\r\n├── pom.xml\r\n└── README.md\r\n```\r\n\r\n### 2. 核心配置文件\r\n根据项目配置的技术栈生成对应的配置文件。\r\n\r\n**后端常见配置：**\r\n- 依赖管理：pom.xml、build.gradle\r\n- 应用配置：application.yml、application.properties\r\n- 日志配置：logback.xml、log4j2.xml\r\n- 数据库配置：数据源、连接池、事务管理\r\n\r\n**前端常见配置：**\r\n- 依赖管理：package.json\r\n- 构建配置：vite.config.js、webpack.config.js\r\n- 环境配置：.env、.env.development、.env.production\r\n- TypeScript配置：tsconfig.json\r\n- 代码规范：.eslintrc、.prettierrc\r\n\r\n### 3. 核心代码文件\r\n\r\n**后端核心文件：**\r\n1. 启动类：Application.java（主入口）\r\n2. 配置类：数据源、缓存、安全、跨域等配置\r\n3. 基础架构：统一返回结果、全局异常处理、拦截器/过滤器、工具类\r\n4. 示例模块：Controller、Service、Repository、Entity、DTO/VO 示例\r\n\r\n**前端核心文件：**\r\n1. 入口文件：main.js/main.ts、App.vue\r\n2. 路由配置：router/index.js\r\n3. 状态管理：store/index.js\r\n4. API 封装：axios 封装（请求/响应拦截器）、API 接口模块\r\n5. 组件示例：布局组件、通用组件、业务组件\r\n6. 工具类：utils/、constants/\r\n\r\n### 4. 数据库设计（如果需要生成 DDL）\r\n\r\n\r\n\r\n### 5. API 文档（如果需要生成 API 文档）\r\n\r\n\r\n\r\n### 6. 环境搭建指南\r\n\r\n请根据项目配置的技术栈提供：\r\n\r\n1. **开发环境要求**：列出所需的开发工具、版本和依赖\r\n2. **本地启动步骤**：\r\n   - 克隆项目\r\n   - 安装依赖\r\n   - 配置数据库（创建数据库、执行 DDL、修改连接配置）\r\n   - 启动服务\r\n   - 访问地址\r\n\r\n### 7. 部署说明\r\n\r\n请根据项目配置的技术栈提供：\r\n\r\n1. **打包构建**：生产环境构建命令和输出物\r\n2. **服务器部署**：Docker 容器化部署或传统部署方案\r\n3. **环境配置**：生产环境变量、数据库连接、中间件配置\r\n4. **启动服务**：服务启动命令和进程管理\r\n\r\n### 8. README.md 文档\r\n提供完整的 README 文档，包括：\r\n- 项目简介\r\n- 技术栈说明\r\n- 功能特性\r\n- 快速开始\r\n- 项目结构说明\r\n- 开发规范\r\n- 常见问题\r\n- 联系方式\r\n\r\n---\r\n\r\n## 输出格式要求\r\n\r\n1. **清晰的章节划分**：使用 Markdown 格式，清晰的标题层级\r\n2. **代码块标注语言**：所有代码块使用 ```语言 标注\r\n3. **注释完整**：关键代码添加中文注释说明\r\n4. **目录可展开**：提供完整的目录结构，必要时可以展开显示文件内容\r\n5. **实用性优先**：生成的代码可以直接运行使用，避免空壳代码\r\n\r\n---\r\n\r\n## 注意事项\r\n\r\n- ⚠️ 严格按照用户配置的技术栈生成代码，不要随意替换\r\n- ⚠️ 代码规范符合对应语言的最佳实践（如 Java 使用驼峰命名，数据库使用下划线）\r\n- ⚠️ 配置文件中的敏感信息使用占位符（如数据库密码使用 ${DB_PASSWORD}）\r\n- ⚠️ 确保生成的依赖版本兼容，避免版本冲突\r\n- ⚠️ 提供的示例代码要完整可运行，不要省略关键部分\r\n\r\n---\r\n\r\n## 开始生成\r\n\r\n请根据以上要求，生成完整的项目代码结构和文档。确保内容详实、规范、可直接使用。', NULL, NULL, 'success', NULL, 0, '2025-12-03 17:40:08', '2025-12-03 17:40:08');
INSERT INTO `generation_history` VALUES (1996154297700065281, 1995800948647686146, 'cd ', '', '后端: Java + Spring Boot 3 (Jakarta EE 10 based); 前端: Vue 3 (Composition API); 数据库: MySQL 8.0 (LTS)', NULL, 0, 0, '## 角色设定\r\n你是一位资深的全栈架构师和技术专家，精通各类编程语言、框架和最佳实践。你现在的任务是根据我给你提供的项目配置信息，生成完整、规范、可直接使用的项目代码结构。\r\n\r\n## 核心要求\r\n1. **代码质量**：遵循业界最佳实践，代码规范、注释清晰\r\n2. **项目结构**：层次分明，模块化设计，易于维护和扩展\r\n3. **配置完整**：包含所有必要的配置文件（如 pom.xml、package.json、application.yml 等）\r\n4. **技术栈匹配**：严格按照用户指定的技术栈生成代码\r\n\r\n---\r\n\r\n## 项目配置信息\r\n\r\n>>> 角色设定：资深架构师。请根据以下配置生成项目结构代码。\n\n【1. 全局描述】\n（未填写）\n\n【2. 后端 (Java)】\n- Name: cd \n- Framework: Spring Boot 3 (Jakarta EE 10 based)\n- Build: Maven 3.9+\n- Env: JDK 21 (LTS - Recommended)\n\n【3. 前端】\n- Type: Web/H5\n- Name: ds \n- Framework: Vue 3 (Composition API)\n- Build Tool: Vite (Rollup based)\n- Package Manager: pnpm (Recommended)\n- Node Env: 20.x (Active LTS)\n- UI: Element Plus\n\n【4. 数据库】\n- Type: MySQL 8.0 (LTS)\n- ORM: MyBatis\n- Desc: \n\n\r\n\r\n---\r\n\r\n## 生成内容要求\r\n\r\n### 1. 项目目录结构\r\n请提供完整的目录树结构，包括：\r\n- 源代码目录（src/main、src/test）\r\n- 配置文件目录（config、resources）\r\n- 静态资源目录（static、assets）\r\n- 文档目录（docs）\r\n- 脚本目录（scripts）\r\n\r\n\r\n### 2. 核心代码文件\r\n\r\n**后端核心文件：**\r\n1. 启动类：Application.java（主入口）\r\n2. 配置类：数据源、缓存、安全、跨域等配置\r\n3. 基础架构：统一返回结果、全局异常处理、拦截器/过滤器、工具类\r\n4. 示例模块：Controller、Service、Repository、Entity、DTO/VO 示例\r\n\r\n**前端核心文件：**\r\n1. 入口文件：main.js/main.ts、App.vue\r\n2. 路由配置：router/index.js\r\n3. 状态管理：store/index.js\r\n4. API 封装：axios 封装（请求/响应拦截器）、API 接口模块\r\n5. 组件示例：布局组件、通用组件、业务组件\r\n6. 工具类：utils/、constants/\r\n\r\n### 3. 数据库设计（如果需要生成 DDL）\r\n\r\n\r\n\r\n### 4. API 文档（如果需要生成 API 文档）\r\n\r\n\r\n\r\n\r\n## 输出格式要求\r\n\r\n1. **清晰的章节划分**：使用 Markdown 格式，清晰的标题层级\r\n2. **代码块标注语言**：所有代码块使用 ```语言 标注\r\n3. **注释完整**：关键代码添加中文注释说明\r\n4. **目录可展开**：提供完整的目录结构，必要时可以展开显示文件内容\r\n5. **实用性优先**：生成的代码可以直接运行使用，避免空壳代码\r\n\r\n---\r\n\r\n## 注意事项\r\n\r\n- ⚠️ 严格按照用户配置的技术栈生成代码，不要随意替换\r\n- ⚠️ 代码规范符合对应语言的最佳实践（如 Java 使用驼峰命名，数据库使用下划线）\r\n- ⚠️ 配置文件中的敏感信息使用占位符（如数据库密码使用 ${DB_PASSWORD}）\r\n- ⚠️ 确保生成的依赖版本兼容，避免版本冲突\r\n- ⚠️ 提供的示例代码要完整可运行，不要省略关键部分\r\n\r\n---', NULL, NULL, 'success', NULL, 0, '2025-12-03 17:47:26', '2025-12-03 17:47:26');
INSERT INTO `generation_history` VALUES (1996155432821334017, 1995800948647686146, 'houduan', 'miaoshu', '后端: Java + Spring Boot 3 (Jakarta EE 10 based); 前端: Vue 3 (Composition API); 数据库: MySQL 8.0 (LTS)', NULL, 0, 0, '## 角色设定\r\n你是一位资深的全栈架构师和技术专家，精通各类编程语言、框架和最佳实践。你现在的任务是根据我给你提供的项目配置信息，生成完整、规范、可直接使用的项目代码结构。\r\n\r\n## 核心要求\r\n1. **代码质量**：遵循业界最佳实践，代码规范、注释清晰\r\n2. **项目结构**：层次分明，模块化设计，易于维护和扩展\r\n3. **配置完整**：包含所有必要的配置文件（如 pom.xml、package.json、application.yml 等）\r\n4. **技术栈匹配**：严格按照用户指定的技术栈生成代码\r\n\r\n---\r\n\r\n## 项目配置信息\r\n\r\n>>> 角色设定：资深架构师。请根据以下配置生成项目结构代码。\n\n【1. 全局描述】\nmiaoshu\n\n【2. 后端 (Java)】\n- Name: houduan\n- Framework: Spring Boot 3 (Jakarta EE 10 based)\n- Build: Maven 3.9+\n- Env: JDK 21 (LTS - Recommended)\n\n【3. 前端】\n- Type: Web/H5\n- Name: qianduan\n- Framework: Vue 3 (Composition API)\n- Build Tool: Vite (Rollup based)\n- Package Manager: pnpm (Recommended)\n- Node Env: 20.x (Active LTS)\n- UI: Element Plus\n\n【4. 数据库】\n- Type: MySQL 8.0 (LTS)\n- ORM: MyBatis\n- Desc: \n\n\r\n\r\n---\r\n\r\n## 生成内容要求\r\n\r\n### 1. 项目目录结构\r\n请提供完整的目录树结构，包括：\r\n- 源代码目录（src/main、src/test）\r\n- 配置文件目录（config、resources）\r\n- 静态资源目录（static、assets）\r\n- 文档目录（docs）\r\n- 脚本目录（scripts）\r\n\r\n\r\n### 2. 核心代码文件\r\n\r\n**后端核心文件：**\r\n1. 启动类：Application.java（主入口）\r\n2. 配置类：数据源、缓存、安全、跨域等配置\r\n3. 基础架构：统一返回结果、全局异常处理、拦截器/过滤器、工具类\r\n4. 示例模块：Controller、Service、Repository、Entity、DTO/VO 示例\r\n\r\n**前端核心文件：**\r\n1. 入口文件：main.js/main.ts、App.vue\r\n2. 路由配置：router/index.js\r\n3. 状态管理：store/index.js\r\n4. API 封装：axios 封装（请求/响应拦截器）、API 接口模块\r\n5. 组件示例：布局组件、通用组件、业务组件\r\n6. 工具类：utils/、constants/\r\n\r\n### 3. 数据库设计（如果需要生成 DDL）\r\n\r\n\r\n\r\n### 4. API 文档（如果需要生成 API 文档）\r\n\r\n\r\n\r\n\r\n## 输出格式要求\r\n\r\n1. **清晰的章节划分**：使用 Markdown 格式，清晰的标题层级\r\n2. **代码块标注语言**：所有代码块使用 ```语言 标注\r\n3. **注释完整**：关键代码添加中文注释说明\r\n4. **目录可展开**：提供完整的目录结构，必要时可以展开显示文件内容\r\n5. **实用性优先**：生成的代码可以直接运行使用，避免空壳代码\r\n\r\n---\r\n\r\n## 注意事项\r\n\r\n- ⚠️ 严格按照用户配置的技术栈生成代码，不要随意替换\r\n- ⚠️ 代码规范符合对应语言的最佳实践（如 Java 使用驼峰命名，数据库使用下划线）\r\n- ⚠️ 配置文件中的敏感信息使用占位符（如数据库密码使用 ${DB_PASSWORD}）\r\n- ⚠️ 确保生成的依赖版本兼容，避免版本冲突\r\n- ⚠️ 提供的示例代码要完整可运行，不要省略关键部分\r\n\r\n---', NULL, NULL, 'success', NULL, 0, '2025-12-03 17:51:57', '2025-12-03 17:51:57');
INSERT INTO `generation_history` VALUES (1996158480906014722, 1995800948647686146, 'server', '描述', '后端: Java + Spring Boot 3 (Jakarta EE 10 based); 前端: Vue 3 (Composition API); 数据库: MySQL 8.0 (LTS)', NULL, 0, 0, '```markdown\n## 角色设定\n你是一位资深全栈架构师与技术专家，精通 Spring Boot、Vue 3、MyBatis、MySQL 等主流技术栈。你将根据项目配置信息，生成完整、规范、可直接运行的项目结构与代码模板，涵盖后端服务、前端界面、数据库设计、API 文档及部署指南，严格遵循业界最佳实践。\n\n---\n\n## 核心要求\n\n1. **架构清晰**：采用分层架构（Controller → Service → Repository → Entity），模块化划分（如 auth、user、order），支持扩展。\n2. **代码质量**：\n   - 遵循 Java 8+ / Vue 3 语义规范\n   - 命名规范：类/方法用驼峰，字段/表用下划线（如 `user_id`）\n   - 注释规范：类级注释 + 方法级注释 + 关键逻辑注释（中文）\n   - 代码风格：Google Java Style + Vue 3 Composition API 最佳实践\n3. **配置完整**：\n   - 包含 pom.xml / package.json / application.yml / .env 等\n   - 敏感配置使用占位符（如 `${DB_PASSWORD}`）\n   - 支持多环境配置（dev/prod/test）\n4. **技术栈匹配**：\n   - 后端：Spring Boot 3 (Jakarta EE 10) + MyBatis + MySQL 8.0\n   - 前端：Vue 3 + Vite + Element Plus + pnpm\n   - 工具链：Maven 3.9+, JDK 21, Node.js 20.x\n\n---\n\n## 项目配置信息\n\n>>> 角色设定：资深架构师。请根据以下配置生成完整项目结构与代码模板。\n\n【1. 全局描述】  \n构建一个支持用户认证、权限控制、RESTful API 的企业级前后端分离系统，具备高内聚低耦合、可扩展、易维护的架构。\n\n【2. 后端 (Java)】  \n- Name: server  \n- Framework: Spring Boot 3 (Jakarta EE 10 based)  \n- Build: Maven 3.9+  \n- Env: JDK 21 (LTS - Recommended)  \n- ORM: MyBatis  \n- 安全框架: Spring Security 6.x  \n- 数据验证: Hibernate Validator + JSR 380  \n- 日志: SLF4J + Logback  \n- 缓存: Redis (可选)  \n- 跨域: CorsFilter / @CrossOrigin  \n- 异常处理: 统一异常处理器 + 自定义异常枚举  \n- 拦截器: 请求日志、权限校验、参数校验  \n\n【3. 前端】  \n- Type: Web/H5  \n- Name: frontend  \n- Framework: Vue 3 (Composition API)  \n- Build Tool: Vite (Rollup based)  \n- Package Manager: pnpm (Recommended)  \n- Node Env: 20.x (Active LTS)  \n- UI: Element Plus  \n- 状态管理: Pinia (替代 Vuex)  \n- API 封装: Axios + Interceptors (请求拦截/响应拦截)  \n- 路由: Vue Router 4.x  \n- 校验: VeeValidate 或 Element Plus 表单校验  \n\n【4. 数据库】  \n- Type: MySQL 8.0 (LTS)  \n- ORM: MyBatis  \n- Desc: 使用 MyBatis-Plus 实现 CRUD + 条件构造器 + 分页插件  \n- 主键策略: AUTO（自增）  \n- 字段命名: 下划线命名，驼峰映射  \n- 表关联: 多对一、一对多、多对多支持  \n- 索引优化: 聚簇索引、覆盖索引、联合索引合理设计  \n\n---\n\n## 生成内容要求\n\n### 1. 项目目录结构（含展开示例）\n\n#### 后端（server）\n```\nsrc/main/java/com/example/server/\n├── config/                 # 配置类（DataSource、Redis、Security等）\n├── controller/             # 控制器层\n├── service/                # 业务逻辑层（Service + ServiceImpl）\n├── repository/             # 数据访问层（Mapper）\n├── entity/                 # 实体类（Entity + DTO/VO）\n├── util/                   # 工具类（工具方法、加密、JSON转换等）\n├── interceptor/            # 拦截器（登录校验、日志记录等）\n├── exception/              # 自定义异常类\n├── security/               # 安全配置（Authentication、Authorization）\n├── filter/                 # 过滤器（跨域、请求日志等）\n├── dto/                    # 数据传输对象（DTO/VO/Request/Response）\n└── Application.java        # 启动主类\n```\n\n#### 前端（frontend）\n```\nsrc/\n├── main.ts                 # 入口文件\n├── App.vue                 # 根组件\n├── router/                 # 路由配置\n│   └── index.ts\n├── store/                  # Pinia 状态管理\n│   └── index.ts\n├── api/                    # API 封装模块\n│   └── request.ts\n├── utils/                  # 工具函数（时间、格式化、校验等）\n├── components/             # 通用/业务组件\n│   ├── Layout.vue          # 布局组件\n│   └── Table.vue           # 通用表格组件\n├── views/                  # 页面视图\n│   ├── Login.vue\n│   └── Home.vue\n└── assets/                 # 静态资源（图标、图片）\n```\n\n#### 脚本与配置\n```\nscripts/\n├── start.sh                # 启动脚本（后端）\n├── build.sh                # 构建脚本（前端）\n└── deploy.sh               # 部署脚本（可选）\n\nconfig/\n├── application-dev.yml     # 开发环境配置\n├── application-prod.yml    # 生产环境配置\n└── application-test.yml    # 测试环境配置\n\ndocs/\n├── design.md               # 项目设计文档\n├── api.md                  # 接口文档（Swagger 自动生成）\n└── deployment.md           # 部署指南\n\npom.xml                    # Maven 依赖配置\npackage.json               # 前端依赖配置\n.env                       # 环境变量配置（开发/生产）\n```\n\n---\n\n### 2. 核心代码文件（示例模板）\n\n#### 后端核心文件\n\n```java\n// Application.java\n@SpringBootApplication\n@EnableSwagger2WebMvc // Swagger 集成（可选）\npublic class Application {\n    public static void main(String[] args) {\n        SpringApplication.run(Application.class, args);\n    }\n}\n```\n\n```java\n// config/WebConfig.java\n@Configuration\npublic class WebConfig {\n    @Bean\n    public WebMvcConfigurer webMvcConfigurer() {\n        return new WebMvcConfigurer() {\n            @Override\n            public void addInterceptors(InterceptorRegistry registry) {\n                registry.addInterceptor(new AuthInterceptor()).addPathPatterns(\"/**\");\n            }\n        };\n    }\n}\n```\n\n```java\n// controller/UserController.java\n@RestController\n@RequestMapping(\"/api/users\")\n@RequiredArgsConstructor\npublic class UserController {\n\n    private final UserService userService;\n\n    @PostMapping\n    public Result createUser(@RequestBody UserDTO userDTO) {\n        return Result.success(userService.createUser(userDTO));\n    }\n\n    @GetMapping(\"/{id}\")\n    public Result getUser(@PathVariable Long id) {\n        return Result.success(userService.getUser(id));\n    }\n}\n```\n\n```java\n// service/UserService.java\n@Service\n@Transactional\npublic class UserService {\n    @Autowired\n    private UserRepository userRepository;\n\n    public User createUser(UserDTO dto) {\n        User entity = new User();\n        BeanUtils.copyProperties(dto, entity);\n        return userRepository.save(entity);\n    }\n}\n```\n\n```java\n// entity/User.java\n@Data\n@TableName(\"user\")\npublic class User {\n    @TableId(type = IdType.AUTO)\n    private Long id;\n    private String username;\n    private String password;\n    private Integer status; // 0:禁用 1:启用\n}\n```\n\n```java\n// dto/UserDTO.java\n@Data\npublic class UserDTO {\n    private String username;\n    private String password;\n    private String email;\n}\n```\n\n```java\n// util/Result.java\n@Data\npublic class Result<T> {\n    private int code;\n    private String message;\n    private T data;\n\n    public static <T> Result<T> success(T data) {\n        Result<T> result = new Result<>();\n        result.setCode(200);\n        result.setMessage(\"成功\");\n        result.setData(data);\n        return result;\n    }\n}\n```\n\n#### 前端核心文件\n\n```ts\n// main.ts\nimport { createApp } from \'vue\'\nimport { createPinia } from \'pinia\'\nimport App from \'./App.vue\'\nimport router from \'./router\'\n\nconst app = createApp(App)\napp.use(router)\napp.use(createPinia())\napp.mount(\'#app\')\n```\n\n```ts\n// router/index.ts\nimport { createRouter, createWebHistory } from \'vue-router\'\n\nconst routes = [\n  { path: \'/\', redirect: \'/login\' },\n  { path: \'/login\', component: () => import', NULL, NULL, 'success', NULL, 0, '2025-12-03 18:04:03', '2025-12-03 18:04:55');
INSERT INTO `generation_history` VALUES (1996171307796414465, 1995800948647686146, 'cs', '测试生成', '后端: Java + Spring Boot 3 (Jakarta EE 10 based); 前端: Vue 3 (Composition API); 数据库: MySQL 8.0 (LTS)', NULL, 1, 0, '```markdown\n## 角色设定\n你是一位资深全栈架构师与工程专家，精通 Spring Boot、Vue 3、MySQL、MyBatis 等主流技术栈。当前任务是基于用户提供的项目配置，生成一套**结构完整、规范统一、可直接落地开发**的项目模板，适配 Cursor IDE 的智能代码生成与项目初始化能力。\n\n---\n\n## 项目名称：cs（后端） + sc（前端）\n## 项目功能：测试生成 —— 用于快速搭建具备标准分层架构、权限认证、数据隔离、API 接口与文档的前后端分离系统\n\n---\n\n## 核心设计原则\n- **分层架构**：Controller → Service → Repository → Entity，严格解耦\n- **模块化设计**：按业务领域划分模块（如 user、auth、system），支持独立开发与插拔\n- **设计模式**：采用 IOC、AOP、策略模式、工厂模式提升扩展性\n- **工程化规范**：遵循 Java 命名规范（驼峰）、数据库命名规范（下划线）、注释规范（Javadoc + 业务注释）\n- **安全加固**：JWT 认证、权限拦截器、SQL 注入防护、参数校验（Hibernate Validator）、敏感字段加密存储\n- **高可用性**：支持多租户隔离、乐观锁并发控制、审计字段追踪、自动健康检查\n- **部署友好**：提供 Dockerfile、Nginx 配置、环境变量占位符、CI/CD 脚本模板\n\n---\n\n## 技术栈选型与最佳实践\n\n### 后端 (Java)\n- **框架**：Spring Boot 3.2.x（Jakarta EE 10+），兼容 JDK 21 LTS\n- **构建工具**：Maven 3.9+，推荐使用 `spring-boot-starter-parent` 统一版本管理\n- **ORM**：MyBatis Plus 3.6.x，支持 CRUD 操作 + 自动映射 + 条件构造器\n- **安全**：Spring Security + JWT + OAuth2（可选）\n- **缓存**：Redis（集成 Spring Data Redis + 缓存注解 @Cacheable）\n- **异步**：@Async + TaskExecutor + CompletableFuture\n- **日志**：Logback + SLF4J，区分 ERROR/WARN/INFO/DEBUG\n- **监控**：Actuator + Prometheus + Grafana（可选）\n\n✅ 最佳实践：\n- 使用 `@ConfigurationProperties` 管理配置\n- 使用 `@ComponentScan` 控制扫描范围\n- 使用 `@Profile` 实现多环境切换\n- 使用 `@ConditionalOnProperty` 动态加载模块\n\n### 前端 (Vue 3)\n- **框架**：Vue 3 + Composition API，响应式编程模型\n- **构建工具**：Vite + Rollup，极速冷启动 + 按需加载\n- **包管理**：pnpm 8.x+，避免 npm 安装冲突\n- **状态管理**：Pinia（替代 Vuex），支持模块化、类型安全\n- **路由**：Vue Router 4，支持懒加载 + 路由守卫\n- **UI 库**：Element Plus，中文组件库，开箱即用\n- **请求库**：Axios + 请求拦截器 + 响应拦截器 + 请求重试机制\n- **类型系统**：TypeScript + Vue 3 TS 支持，强类型约束\n\n✅ 最佳实践：\n- 使用 `defineProps` / `defineEmits` 明确组件通信\n- 使用 `useRoute` / `useRouter` 管理路由状态\n- 使用 `useStore` 管理全局状态\n- 使用 `useFetch` / `useRequest` 封装 API 请求\n- 使用 `vite.config.ts` 自定义构建配置\n\n### 数据库\n- **类型**：MySQL 8.0 LTS，InnoDB 引擎\n- **字符集**：utf8mb4（支持 Emoji）\n- **连接池**：HikariCP（默认配置优化）\n- **SQL 注入防护**：MyBatis 参数绑定 + 防御性编码\n\n✅ 最佳实践：\n- 所有表字段必须加 COMMENT\n- 主键自增或雪花算法均可，建议雪花算法便于分布式场景\n- 逻辑删除字段 `is_deleted TINYINT DEFAULT 0`\n- 乐观锁字段 `version INT DEFAULT 0`\n- 审计字段 `create_time`, `update_time`, `create_by`, `update_by`\n- 多租户字段 `tenant_id BIGINT`（默认为 0 表示公共租户）\n\n---\n\n## 项目目录结构（Cursor IDE 可展开查看）\n\n```\ncs/\n├── .mvn/\n│   └── wrapper/\n├── src/\n│   ├── main/\n│   │   ├── java/\n│   │   │   └── com/example/cs/\n│   │   │       ├── Application.java\n│   │   │       ├── config/\n│   │   │       │   ├── DataSourceConfig.java\n│   │   │       │   ├── SecurityConfig.java\n│   │   │       │   ├── CacheConfig.java\n│   │   │       │   ├── WebMvcConfig.java\n│   │   │       │   ├── SwaggerConfig.java\n│   │   │       │   └── MyBatisPlusConfig.java\n│   │   │       ├── exception/\n│   │   │       │   ├── GlobalExceptionHandler.java\n│   │   │       │   └── CustomException.java\n│   │   │       ├── util/\n│   │   │       │   ├── IdGenerator.java\n│   │   │       │   ├── DateUtils.java\n│   │   │       │   └── EncryptUtil.java\n│   │   │       ├── service/\n│   │   │       │   ├── impl/\n│   │   │       │   │   └── UserServiceImpl.java\n│   │   │       │   └── UserSerivce.java\n│   │   │       ├── controller/\n│   │   │       │   └── UserController.java\n│   │   │       ├── repository/\n│   │   │       │   └── UserMapper.java\n│   │   │       ├── dto/\n│   │   │       │   └── UserDTO.java\n│   │   │       ├── vo/\n│   │   │       │   └── UserVO.java\n│   │   │       └── entity/\n│   │   │           └── User.java\n│   │   └── resources/\n│   │       ├── application.yml\n│   │       ├── logging.properties\n│   │       ├── db.sql\n│   │       ├── static/\n│   │       │   └── index.html\n│   │       └── templates/\n│   └── test/\n│       └── java/\n│           └── com/example/cs/\n│               └── TestControllerTest.java\n├── pom.xml\n├── mvnw\n├── mvnw.cmd\n└── README.md\n\nsc/\n├── public/\n│   └── index.html\n├── src/\n│   ├── main/\n│   │   ├── vue/\n│   │   │   ├── App.vue\n│   │   │   ├── main.js\n│   │   │   ├── router/\n│   │   │   │   └── index.js\n│   │   │   ├── store/\n│   │   │   │   └── index.js\n│   │   │   ├── api/\n│   │   │   │   └── api.js\n│   │   │   ├── components/\n│   │   │   │   └── Layout.vue\n│   │   │   ├── utils/\n│   │   │   │   └── request.js\n│   │   │   └── views/\n│   │   │       └── Home.vue\n│   │   └── tsconfig.json\n│   └── package.json\n├── vite.config.ts\n├── pnpm-workspace.yaml\n├── .env.example\n├── README.md\n└── .gitignore\n```\n\n---\n\n## 核心代码文件模板\n\n### 后端核心文件\n\n#### 启动类：Application.java\n```java\n@SpringBootApplication\n@EnableSwagger2WebMvc\n@MapperScan(\"com.example.cs.repository\")\npublic class Application {\n    public static void main(String[] args) {\n        SpringApplication.run(Application.class, args);\n    }\n}\n```\n\n#### 配置类：SecurityConfig.java\n```java\n@Configuration\n@EnableWebSecurity\npublic class SecurityConfig {\n\n    @Bean\n    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {\n        http.csrf().disable()\n            .authorizeHttpRequests(authz -> authz\n                .requestMatchers(\"/api/v1/auth/**\").permitAll()\n                .anyRequest().authenticated()\n            )\n            .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS));\n        return http.build();\n    }\n\n    @Bean\n    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {\n        return config.getAuthenticationManager();\n    }\n}\n```\n\n#### 全局异常处理器：GlobalExceptionHandler.java\n```java\n@RestControllerAdvice\npublic class GlobalExceptionHandler {\n\n    @ExceptionHandler(Exception.class)\n    public ResponseEntity<ErrorResponse> handleException(Exception e) {\n        log', '```sql\nCREATE DATABASE IF NOT EXISTS cs CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\n\nUSE cs;\n\n-- 用户表\nCREATE TABLE IF NOT EXISTS `user` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'用户ID\',\n  `username` VARCHAR(50) NOT NULL COMMENT \'用户名\',\n  `password` VARCHAR(255) NOT NULL COMMENT \'密码（加密）\',\n  `email` VARCHAR(100) COMMENT \'邮箱\',\n  `phone` VARCHAR(20) COMMENT \'手机号\',\n  `avatar_url` VARCHAR(255) COMMENT \'头像URL\',\n  `status` TINYINT DEFAULT 1 COMMENT \'状态：1-启用，0-禁用\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_username` (`username`),\n  UNIQUE KEY `uk_email` (`email`),\n  UNIQUE KEY `uk_phone` (`phone`),\n  INDEX `idx_status` (`status`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'用户表\';\n\n-- 角色表\nCREATE TABLE IF NOT EXISTS `role` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'角色ID\',\n  `name` VARCHAR(50) NOT NULL COMMENT \'角色名称\',\n  `description` TEXT COMMENT \'角色描述\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_name` (`name`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'角色表\';\n\n-- 权限表\nCREATE TABLE IF NOT EXISTS `permission` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'权限ID\',\n  `name` VARCHAR(100) NOT NULL COMMENT \'权限名称\',\n  `code` VARCHAR(100) NOT NULL COMMENT \'权限编码（如：user:list）\',\n  `description` TEXT COMMENT \'权限描述\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_code` (`code`),\n  INDEX `idx_name` (`name`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'权限表\';\n\n-- 用户角色关联表\nCREATE TABLE IF NOT EXISTS `user_role` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'关联ID\',\n  `user_id` BIGINT UNSIGNED NOT NULL COMMENT \'用户ID\',\n  `role_id` BIGINT UNSIGNED NOT NULL COMMENT \'角色ID\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_user_role` (`user_id`, `role_id`),\n  INDEX `idx_user_id` (`user_id`),\n  INDEX `idx_role_id` (`role_id`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'用户角色关联表\';\n\n-- 角色权限关联表\nCREATE TABLE IF NOT EXISTS `role_permission` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'关联ID\',\n  `role_id` BIGINT UNSIGNED NOT NULL COMMENT \'角色ID\',\n  `permission_id` BIGINT UNSIGNED NOT NULL COMMENT \'权限ID\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_role_permission` (`role_id`, `permission_id`),\n  INDEX `idx_role_id` (`role_id`),\n  INDEX `idx_permission_id` (`permission_id`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'角色权限关联表\';\n\n-- 系统日志表\nCREATE TABLE IF NOT EXISTS `system_log` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'日志ID\',\n  `user_id` BIGINT UNSIGNED COMMENT \'用户ID\',\n  `operation` VARCHAR(100) NOT NULL COMMENT \'操作类型\',\n  `description` TEXT COMMENT \'操作描述\',\n  `ip_address` VARCHAR(45) COMMENT \'IP地址\',\n  `user_agent` TEXT COMMENT \'用户代理\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  INDEX `idx_user_id` (`user_id`),\n  INDEX `idx_create_time` (`create_time`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'系统日志表\';\n\n-- 数据字典表\nCREATE TABLE IF NOT EXISTS `dict_type` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'字典类型ID\',\n  `name` VARCHAR(50) NOT NULL COMMENT \'字典类型名称\',\n  `code` VARCHAR(50) NOT NULL COMMENT \'字典类型编码\',\n  `description` TEXT COMMENT \'字典类型描述\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_code` (`code`),\n  INDEX `idx_name` (`name`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'数据字典类型表\';\n\n-- 字典数据表\nCREATE TABLE IF NOT EXISTS `dict_data` (\n  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'字典数据ID\',\n  `type_id` BIGINT UNSIGNED NOT NULL COMMENT \'字典类型ID\',\n  `label` VARCHAR(100) NOT NULL COMMENT \'字典标签\',\n  `value` VARCHAR(100) NOT NULL COMMENT \'字典值\',\n  `sort_order` INT DEFAULT 0 COMMENT \'排序\',\n  `description` TEXT COMMENT \'描述\',\n  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n  `is_deleted` TINYINT DEFAULT 0 COMMENT \'逻辑删除：0-未删除，1-已删除\',\n  PRIMARY KEY (`id`),\n  UNIQUE KEY `uk_type_value` (`type_id`, `value`),\n  INDEX `idx_type_id` (`type_id`),\n  INDEX `idx_label` (`label`),\n  INDEX `idx_sort_order` (`sort_order`),\n  INDEX `idx_is_deleted` (`is_deleted`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT=\'数据字典数据表\';\n```', NULL, 'success', NULL, 0, '2025-12-03 18:55:02', '2025-12-03 18:55:57');
INSERT INTO `generation_history` VALUES (1996180096553648129, 1995800948647686146, 'cssd', '测试输出长度', '后端: Java + Spring Boot 3 (Jakarta EE 10 based); 前端: Vue 3 (Composition API); 数据库: MySQL 8.0 (LTS)', NULL, 1, 1, '# Cursor IDE 项目提示词：cssd —— 高性能后端服务测试输出长度系统\n\n## 角色设定\n你是一位资深全栈架构师与技术文档专家，精通 Java 生态、Vue 3 响应式体系与企业级系统架构设计。你的任务是基于以下配置，生成**生产级、可直接部署运行**的完整项目结构，遵循行业最佳实践、模块化分层、可扩展性强、符合企业安全规范。所有代码必须注释清晰、命名规范、依赖兼容、无冗余字段，支持后续功能扩展。\n\n---\n\n## 项目概述\n**项目名称**：cssd（Character Size & String Duration）  \n**核心目标**：构建一个高吞吐、低延迟的后端服务，用于精确测量并返回字符串输出长度（含编码、换行、特殊字符等），支持前端可视化对比与 API 调用。系统需具备完整认证、审计、多租户隔离能力，适合作为性能测试工具链的基础组件。\n\n---\n\n## 技术栈配置（严格遵循）\n\n| 层级 | 技术 | 版本 | 说明 |\n|------|------|------|------|\n| **后端** | Java | JDK 21 (LTS) | 使用 `--enable-preview` 仅限实验特性，生产禁用 |\n| | Spring Boot | 3.2.x (Jakarta EE 10) | 使用 `spring-boot-starter-web`, `spring-boot-starter-validation` |\n| | 构建工具 | Maven 3.9+ | 使用 `maven-compiler-plugin` 指定 Java 21，启用 `--release` |\n| | ORM | MyBatis-Plus 3.5+ | 代替 MyBatis，内置通用 CRUD、分页、自动填充 |\n| | 数据库 | MySQL 8.0 | `utf8mb4` + `InnoDB`，启用 `sql_mode=STRICT_TRANS_TABLES` |\n| **前端** | 框架 | Vue 3 + Composition API | 使用 `<script setup>` 语法 |\n| | 构建工具 | Vite 5.x (Rollup) | 配置 `resolve.alias`、`server.hmr`、`build.rollupOptions` |\n| | 包管理器 | pnpm 9.x | 启用 `pnpm store` 与 `shamefully-hoist=false` |\n| | Node.js | 20.x (Active LTS) | 使用 `.nvmrc` 管理版本 |\n| | UI 库 | Element Plus 2.4+ | 按需引入，配合 `unplugin-vue-components` |\n| **其他** | API 文档 | OpenAPI 3.0 | 使用 `springdoc-openapi-starter-webmvc-ui` |\n| | 日志 | Logback + SLF4J | 输出 JSON 格式日志，集成 `logstash-logback-encoder` |\n| | 安全 | Spring Security 6.x | JWT + OAuth2.0 认证，CSRF 关闭（API 服务） |\n\n---\n\n## 架构设计规范\n\n### 1. 后端分层架构（六层模型）\n```\ncssd-backend/\n├── config/              # 全局配置类（非业务）\n├── controller/          # REST API 层（仅接收/返回，无业务逻辑）\n├── service/             # 业务逻辑层（含事务控制）\n├── repository/          # 数据访问层（MyBatis-Plus Mapper）\n├── entity/              # 实体类（对应数据库表）\n├── dto/                 # 数据传输对象（VO/DTO 分离）\n├── exception/           # 全局异常处理器\n├── interceptor/         # 请求拦截器（权限、日志、性能埋点）\n├── util/                # 工具类（字符串处理、加密、时间格式化）\n├── aspect/              # 切面（日志、缓存、性能监控）\n└── initializer/         # 启动初始化（字典加载、缓存预热）\n```\n\n### 2. 设计模式应用\n- **统一响应封装**：`Result<T>` + `ResultCode` 枚举（状态码标准化）\n- **策略模式**：不同字符串处理策略（UTF-8、GBK、Base64）通过 `StringLengthStrategy` 接口扩展\n- **工厂模式**：`StringLengthFactory` 根据参数动态选择策略\n- **模板方法**：基础校验逻辑抽象到 `AbstractService`，子类重写业务\n- **装饰器模式**：日志增强型 Service 包装原始 Service\n- **观察者模式**：输出长度变更事件发布，供监控系统订阅\n\n### 3. 命名规范\n| 类型 | 规范 | 示例 |\n|------|------|------|\n| Java 类 | 驼峰命名，后缀明确 | `StringLengthService`, `UserLoginDTO` |\n| 方法 | 驼峰，动词开头 | `calculateLength()`, `validateInput()` |\n| 字段 | 驼峰 | `inputText`, `createTime` |\n| 数据库表 | 小写+下划线 | `string_length_record` |\n| 数据库字段 | 小写+下划线 | `tenant_id`, `is_deleted` |\n| 前端组件 | PascalCase | `StringLengthAnalyzer.vue` |\n| 前端变量 | camelCase | `computedLength`, `isLoading` |\n| 常量 | 全大写+下划线 | `MAX_INPUT_LENGTH = 10000` |\n\n### 4. 注释规范\n- 所有 public 方法必须有 Javadoc（@param, @return, @throws）\n- 配置类使用 `@ConfigurationProperties` 时标注每个字段含义\n- MyBatis XML 映射文件中每个 `<select>`/`<update>` 必须有 `<!-- 功能说明 -->`\n- 前端函数使用 TypeScript 类型注解，Vue 组件使用 `@vue/compiler-sfc` 的 `<script lang=\"ts\">`\n- 敏感操作（如密码处理、日志脱敏）必须注释“**安全警告：此操作涉及敏感数据**”\n\n---\n\n## 项目目录结构（完整可展开）\n\n```\ncssd/\n├── backend/                           # Java 后端\n│   ├── src/\n│   │   ├── main/\n│   │   │   ├── java/com/cssd/\n│   │   │   │   ├── CssdApplication.java\n│   │   │   │   ├── config/\n│   │   │   │   │   ├── WebConfig.java\n│   │   │   │   │   ├── DataSourceConfig.java\n│   │   │   │   │   ├── RedisConfig.java\n│   │   │   │   │   ├── SecurityConfig.java\n│   │   │   │   │   └── SwaggerConfig.java\n│   │   │   │   ├── controller/\n│   │   │   │   │   └── StringLengthController.java\n│   │   │   │   ├── service/\n│   │   │   │   │   ├── StringLengthService.java\n│   │   │   │   │   └── impl/StringLengthServiceImpl.java\n│   │   │   │   ├── repository/\n│   │   │   │   │   └── StringLengthRecordMapper.java\n│   │   │   │   ├── entity/\n│   │   │   │   │   └── StringLengthRecord.java\n│   │   │   │   ├── dto/\n│   │   │   │   │   ├── StringLengthRequest.java\n│   │   │   │   │   └── StringLengthResponse.java\n│   │   │   │   ├── exception/\n│   │   │   │   │   ├── GlobalExceptionHandler.java\n│   │   │   │   │   └── BusinessException.java\n│   │   │   │   ├── interceptor/\n│   │   │   │   │   └── RequestLogInterceptor.java\n│   │   │   │   ├── util/\n│   │   │   │   │   ├── StringUtils.java\n│   │   │   │   │   ├── EncryptUtil.java\n│   │   │   │   │   └── DateUtil.java\n│   │   │   │   ├── aspect/\n│   │   │   │   │   └── LogAspect.java\n│   │   │   │   └── initializer/\n│   │   │   │       └── InitDictDataInitializer.java\n│   │   │   ├── resources/\n│   │   │   │   ├── application.yml\n│   │   │   │   ├── application-dev.yml\n│   │   │   │   ├── application-prod.yml\n│   │   │   │   ├── logback-spring.xml\n│   │   │   │   └── mapper/\n│   │   │   │       └── StringLengthRecordMapper.xml\n│   │   │   └── test/\n│   │   │       └── java/com/cssd/CssdApplicationTests.java\n│   │   └── pom.xml\n│   └── scripts/\n│       ├── start.sh\n│       └── build-docker.sh\n│\n├── frontend/                          # Vue 3 前', 'CREATE DATABASE IF NOT EXISTS cssd CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\nUSE cssd;\n\nCREATE TABLE `test_output` (\n    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT \'主键ID\',\n    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT \'创建时间\',\n    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT \'更新时间\',\n    `is_deleted` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT \'逻辑删除标志：0-未删除，1-已删除\',\n    `output_content` VARCHAR(65535) NOT NULL COMMENT \'测试输出内容\',\n    PRIMARY KEY (`id`)\n) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT=\'测试输出长度表\';\n\nCREATE INDEX idx_test_output_deleted ON `test_output` (`is_deleted`);\nCREATE INDEX idx_test_output_create_time ON `test_output` (`create_time`);', '# CSSD API 文档 —— 测试输出长度服务\n\n> **项目名称**：CSSD  \n> **项目功能**：测试输出长度（用于验证后端响应数据长度、性能与边界处理）  \n> **技术栈**：Java + Spring Boot 3 (Jakarta EE 10), Vue 3 (Composition API), MySQL 8.0 (LTS)  \n> **API 版本**：v1  \n> **基础路径**：`https://api.cssd.example.com/v1`\n\n---\n\n## 📌 认证说明\n\n所有受保护的 API 端点均需携带 **JWT Token** 进行身份验证。\n\n### 请求头要求：\n```http\nAuthorization: Bearer <your-jwt-token>\n```\n\n### Token 获取方式：\n通过 `/auth/login` 接口获取 Token（无需认证）：\n\n#### ✅ 示例请求：\n```http\nPOST /v1/auth/login\nContent-Type: application/json\n```\n\n#### ✅ 请求体：\n```json\n{\n  \"username\": \"testuser\",\n  \"password\": \"password123\"\n}\n```\n\n#### ✅ 响应示例：\n```json\n{\n  \"code\": 200,\n  \"message\": \"登录成功\",\n  \"data\": {\n    \"token\": \"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9....\"\n  }\n}\n```\n\n> ⚠️ Token 有效期为 24 小时，过期后需重新登录。请在客户端妥善存储 Token（建议使用 HttpOnly Cookie 或内存存储，避免 localStorage 泄露）。\n\n---\n\n## ✅ 统一响应格式\n\n所有 API 响应均遵循以下结构：\n\n```json\n{\n  \"code\": 200,\n  \"message\": \"操作成功\",\n  \"data\": {}\n}\n```\n\n| 字段 | 类型 | 说明 |\n|------|------|------|\n| `code` | Integer | 状态码，见下方错误码表 |\n| `message` | String | 人类可读的提示信息 |\n| `data` | Object / Array | 实际返回的数据，成功时填充，失败时为 `null` |\n\n---\n\n## 🔢 错误码说明\n\n| Code | 说明 | 建议处理 |\n|------|------|----------|\n| 200 | 成功 | 操作正常完成 |\n| 400 | 请求参数错误 | 检查请求体或查询参数格式 |\n| 401 | 未授权（Token 无效或缺失） | 重新登录获取 Token |\n| 403 | 禁止访问（权限不足） | 联系管理员提升权限 |\n| 404 | 资源不存在 | 检查路径或 ID 是否正确 |\n| 500 | 服务器内部错误 | 联系后端支持，提供请求 ID |\n| 503 | 服务不可用 | 稍后重试 |\n\n---\n\n## 📦 主要 API 端点\n\n### 1. 获取指定长度的随机字符串\n\n#### ✅ 请求方法\n`GET`\n\n#### ✅ 请求路径\n`/v1/test/length`\n\n#### ✅ 请求参数\n\n| 参数名 | 类型 | 必填 | 位置 | 说明 |\n|--------|------|------|------|------|\n| `length` | Integer | 是 | Query | 要生成的字符串长度，范围：1 ~ 100000 |\n| `charset` | String | 否 | Query | 字符集（默认：`alphanumeric`），可选：`alphanumeric`, `numeric`, `alphabetic`, `special` |\n\n#### ✅ 示例请求\n```http\nGET /v1/test/length?length=50&charset=alphanumeric\nAuthorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...\n```\n\n#### ✅ 响应示例（成功）\n```json\n{\n  \"code\": 200,\n  \"message\": \"生成成功\",\n  \"data\": {\n    \"generated_string\": \"aB3kL9xQ2mPzR8vF7nJ6wYtE4dS1cXuH5oVb\",\n    \"length\": 50,\n    \"charset\": \"alphanumeric\",\n    \"created_at\": \"2025-04-05T10:30:22Z\"\n  }\n}\n```\n\n#### ✅ 响应示例（长度超出上限）\n```json\n{\n  \"code\": 400,\n  \"message\": \"长度必须在 1 到 100000 之间\",\n  \"data\": null\n}\n```\n\n---\n\n### 2. 获取指定长度的重复字符序列（用于压力测试）\n\n#### ✅ 请求方法\n`GET`\n\n#### ✅ 请求路径\n`/v1/test/repeat`\n\n#### ✅ 请求参数\n\n| 参数名 | 类型 | 必填 | 位置 | 说明 |\n|--------|------|------|------|------|\n| `length` | Integer | 是 | Query | 生成字符序列长度，范围：1 ~ 500000 |\n| `char` | String | 否 | Query | 重复字符，默认为 `*`，支持单字符 |\n\n#### ✅ 示例请求\n```http\nGET /v1/test/repeat?length=10000&char=A\nAuthorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...\n```\n\n#### ✅ 响应示例（成功）\n```json\n{\n  \"code\": 200,\n  \"message\": \"重复字符生成成功\",\n  \"data\": {\n    \"sequence\": \"AAAAAAAAAA... (共10000个A)\",\n    \"length\": 10000,\n    \"character\": \"A\",\n    \"created_at\": \"2025-04-05T10:32:15Z\"\n  }\n}\n```\n\n#### ✅ 响应示例（非法字符）\n```json\n{\n  \"code\": 400,\n  \"message\": \"字符必须为单个字符\",\n  \"data\": null\n}\n```\n\n---\n\n### 3. 获取响应时间与内存使用统计（用于性能监控）\n\n#### ✅ 请求方法\n`GET`\n\n#### ✅ 请求路径\n`/v1/test/metrics`\n\n#### ✅ 请求参数\n\n| 参数名 | 类型 | 必填 | 位置 | 说明 |\n|--------|------|------|------|------|\n| `sample_size` | Integer | 否 | Query | 采样次数，默认 10，最大 100 |\n\n#### ✅ 示例请求\n```http\nGET /v1/test/metrics?sample_size=20\nAuthorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...\n```\n\n#### ✅ 响应示例\n```json\n{\n  \"code\": 200,\n  \"message\": \"性能指标获取成功\",\n  \"data\": {\n    \"average_response_time_ms\": 12.4,\n    \"max_response_time_ms\": 45,\n    \"min_response_time_ms\": 8,\n    \"memory_used_mb\": 215.7,\n    \"cpu_usage_percent\": 18.3,\n    \"sample_count\": 20,\n    \"timestamp\": \"2025-04-05T10:35:00Z\"\n  }\n}\n```\n\n---\n\n### 4. 清理历史测试数据（管理员专用）\n\n> 仅限具有 `ADMIN` 角色的用户访问\n\n#### ✅ 请求方法\n`DELETE`\n\n#### ✅ 请求路径\n`/v1/test/cleanup`\n\n#### ✅ 请求参数\n\n| 参数名 | 类型 | 必填 | 位置 | 说明 |\n|--------|------|------|------|------|\n| `before_days` | Integer | 否 | Query | 删除早于该天数的数据，默认 7 天 |\n\n#### ✅ 示例请求\n```http\nDELETE /v1/test/cleanup?before_days=30\nAuthorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...\n```\n\n#### ✅ 响应示例（成功）\n```json\n{\n  \"code\": 200,\n  \"message\": \"已成功删除 152 条超过 30 天的测试数据\",\n  \"data\": {\n    \"deleted_count\": 152,\n    \"retained_count\": 23,\n    \"purge_threshold_days\": 30\n  }\n}\n```\n\n#### ✅ 响应示例（权限不足）\n```json\n{\n  \"code\": 403,\n  \"message\": \"权限不足，仅管理员可执行清理操作\",\n  \"data\": null\n}\n```\n\n---\n\n## 📚 备注\n\n- 所有时间字段使用 **ISO 8601 格式**（UTC 时间）。\n- 所有 API 均支持 `Content-Type: application/json`。\n- 推荐前端使用 Vue 3', 'success', NULL, 0, '2025-12-03 19:29:57', '2025-12-03 19:30:23');

-- ----------------------------
-- Table structure for operation_log
-- ----------------------------
DROP TABLE IF EXISTS `operation_log`;
CREATE TABLE `operation_log`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `user_id` bigint UNSIGNED NULL DEFAULT NULL COMMENT '用户ID',
  `operation_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作类型：login-登录，register-注册，generate-生成，delete-删除等',
  `operation_module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作模块',
  `operation_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作描述',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求方法',
  `request_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求URL',
  `request_params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '请求参数',
  `response_status` int NULL DEFAULT NULL COMMENT '响应状态码',
  `response_time` int NULL DEFAULT NULL COMMENT '响应时间（毫秒）',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户代理',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_operation_type`(`operation_type` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_user_operation`(`user_id` ASC, `operation_type` ASC, `create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1996211451014422530 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '操作日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of operation_log
-- ----------------------------
INSERT INTO `operation_log` VALUES (1996093769241903106, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 13:46:55', '2025-12-03 13:46:55');
INSERT INTO `operation_log` VALUES (1996134976584163329, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:30:39', '2025-12-03 16:30:39');
INSERT INTO `operation_log` VALUES (1996135015633133570, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:30:49', '2025-12-03 16:30:49');
INSERT INTO `operation_log` VALUES (1996135036218777602, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:30:54', '2025-12-03 16:30:54');
INSERT INTO `operation_log` VALUES (1996135598435868674, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:33:08', '2025-12-03 16:33:08');
INSERT INTO `operation_log` VALUES (1996135629545021441, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:33:15', '2025-12-03 16:33:15');
INSERT INTO `operation_log` VALUES (1996136586475479042, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:37:03', '2025-12-03 16:37:03');
INSERT INTO `operation_log` VALUES (1996136609518985217, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:37:09', '2025-12-03 16:37:09');
INSERT INTO `operation_log` VALUES (1996136696450129922, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:37:30', '2025-12-03 16:37:30');
INSERT INTO `operation_log` VALUES (1996138617659465730, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:45:08', '2025-12-03 16:45:08');
INSERT INTO `operation_log` VALUES (1996139251255222273, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:47:39', '2025-12-03 16:47:39');
INSERT INTO `operation_log` VALUES (1996139299720404994, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 16:47:50', '2025-12-03 16:47:50');
INSERT INTO `operation_log` VALUES (1996142466986147841, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:00:25', '2025-12-03 17:00:25');
INSERT INTO `operation_log` VALUES (1996142474229710849, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:00:27', '2025-12-03 17:00:27');
INSERT INTO `operation_log` VALUES (1996147204800643073, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:19:15', '2025-12-03 17:19:15');
INSERT INTO `operation_log` VALUES (1996149254284505090, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:27:24', '2025-12-03 17:27:24');
INSERT INTO `operation_log` VALUES (1996150764393328641, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:33:24', '2025-12-03 17:33:24');
INSERT INTO `operation_log` VALUES (1996152368374751233, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:39:46', '2025-12-03 17:39:46');
INSERT INTO `operation_log` VALUES (1996152462436212737, 1995800948647686146, 'generate_full', 'generator', '生成完整提示词', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:40:08', '2025-12-03 17:40:08');
INSERT INTO `operation_log` VALUES (1996154297809117186, 1995800948647686146, 'generate_full', 'generator', '生成完整提示词', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:47:26', '2025-12-03 17:47:26');
INSERT INTO `operation_log` VALUES (1996155432938774530, 1995800948647686146, 'generate_full', 'generator', '生成完整提示词', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:51:57', '2025-12-03 17:51:57');
INSERT INTO `operation_log` VALUES (1996155882761170946, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 17:53:44', '2025-12-03 17:53:44');
INSERT INTO `operation_log` VALUES (1996157494015643650, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 18:00:08', '2025-12-03 18:00:08');
INSERT INTO `operation_log` VALUES (1996158696342245378, 1995800948647686146, 'generate_full', 'generator', '生成完整提示词', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 18:04:55', '2025-12-03 18:04:55');
INSERT INTO `operation_log` VALUES (1996171193526796289, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 18:54:34', '2025-12-03 18:54:34');
INSERT INTO `operation_log` VALUES (1996171538780930049, 1995800948647686146, 'generate_full', 'generator', '生成完整提示词', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 18:55:57', '2025-12-03 18:55:57');
INSERT INTO `operation_log` VALUES (1996175170276433922, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:10:22', '2025-12-03 19:10:22');
INSERT INTO `operation_log` VALUES (1996175415609671682, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:11:21', '2025-12-03 19:11:21');
INSERT INTO `operation_log` VALUES (1996176405482299393, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:15:17', '2025-12-03 19:15:17');
INSERT INTO `operation_log` VALUES (1996177956011524097, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:21:27', '2025-12-03 19:21:27');
INSERT INTO `operation_log` VALUES (1996178129085284354, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:22:08', '2025-12-03 19:22:08');
INSERT INTO `operation_log` VALUES (1996178179647619073, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:22:20', '2025-12-03 19:22:20');
INSERT INTO `operation_log` VALUES (1996178242440544258, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:22:35', '2025-12-03 19:22:35');
INSERT INTO `operation_log` VALUES (1996178665167716353, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:24:16', '2025-12-03 19:24:16');
INSERT INTO `operation_log` VALUES (1996179241020489730, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:26:33', '2025-12-03 19:26:33');
INSERT INTO `operation_log` VALUES (1996179958045147138, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:29:24', '2025-12-03 19:29:24');
INSERT INTO `operation_log` VALUES (1996180205139984386, 1995800948647686146, 'generate_full', 'generator', '生成完整提示词', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 19:30:23', '2025-12-03 19:30:23');
INSERT INTO `operation_log` VALUES (1996188934472269826, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 20:05:04', '2025-12-03 20:05:04');
INSERT INTO `operation_log` VALUES (1996209432077860865, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 21:26:31', '2025-12-03 21:26:31');
INSERT INTO `operation_log` VALUES (1996211074508587010, 1995800948647686146, 'logout', 'auth', '用户登出成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 21:33:03', '2025-12-03 21:33:03');
INSERT INTO `operation_log` VALUES (1996211107236741121, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 21:33:10', '2025-12-03 21:33:10');
INSERT INTO `operation_log` VALUES (1996211270390972417, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 21:33:49', '2025-12-03 21:33:49');
INSERT INTO `operation_log` VALUES (1996211451014422529, 1995800948647686146, 'login', 'auth', '用户登录成功', NULL, NULL, NULL, NULL, NULL, '127.0.0.1', NULL, 0, '2025-12-03 21:34:32', '2025-12-03 21:34:32');

-- ----------------------------
-- Table structure for tech_stack
-- ----------------------------
DROP TABLE IF EXISTS `tech_stack`;
CREATE TABLE `tech_stack`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '技术栈ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '技术栈名称',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类:frontend-前端,backend-后端,database-数据库,other-其他',
  `ref_table` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '关联表名:frontend_stack_config/backend_stack_config/database_config',
  `ref_id` bigint UNSIGNED NULL DEFAULT NULL COMMENT '关联表记录ID',
  `github_repo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'GitHub仓库地址(用于获取版本)',
  `default_version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '默认版本号',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '描述',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序顺序',
  `is_active` tinyint NOT NULL DEFAULT 1 COMMENT '是否启用:0-禁用,1-启用',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除:0-未删除,1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name` ASC) USING BTREE,
  INDEX `idx_category`(`category` ASC) USING BTREE,
  INDEX `idx_ref_table_id`(`ref_table` ASC, `ref_id` ASC) USING BTREE,
  INDEX `idx_is_active`(`is_active` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '技术栈配置表(统一索引表)' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tech_stack
-- ----------------------------
INSERT INTO `tech_stack` VALUES (1, 'Web/H5', 'frontend', 'frontend_stack_config', 1, NULL, NULL, 'Web 和移动端 H5 开发', 1, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (2, 'uni-app', 'frontend', 'frontend_stack_config', 2, NULL, NULL, '跨平台小程序开发框架', 2, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (3, 'Taro', 'frontend', 'frontend_stack_config', 3, NULL, NULL, '京东多端开发解决方案', 3, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (4, 'WeChat Native', 'frontend', 'frontend_stack_config', 4, NULL, NULL, '微信原生小程序开发', 4, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (5, 'Mpx', 'frontend', 'frontend_stack_config', 5, NULL, NULL, '滴滴开源小程序框架', 5, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (6, 'mpvue', 'frontend', 'frontend_stack_config', 6, NULL, NULL, '美团开源(已弃用)', 6, 0, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (7, 'Tina.js', 'frontend', 'frontend_stack_config', 7, NULL, NULL, '轻量级小程序框架', 7, 0, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (8, 'Java', 'backend', 'backend_stack_config', 1, NULL, NULL, '企业级开发标准', 10, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (9, 'Python', 'backend', 'backend_stack_config', 2, NULL, NULL, '数据科学与AI与Web', 11, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (10, 'Go', 'backend', 'backend_stack_config', 3, NULL, NULL, '云原生与高并发', 12, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (11, 'Node.js', 'backend', 'backend_stack_config', 4, NULL, NULL, '全栈与实时IO', 13, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (12, 'C# (.NET)', 'backend', 'backend_stack_config', 5, NULL, NULL, '企业级与跨平台', 14, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (13, 'PHP', 'backend', 'backend_stack_config', 6, NULL, NULL, 'Web快速开发', 15, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (14, 'MySQL', 'database', 'database_config', 1, NULL, '8.0', 'Web开发首选关系型数据库', 20, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (15, 'PostgreSQL', 'database', 'database_config', 2, NULL, '16', '最先进的开源关系型数据库', 21, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (16, 'Oracle', 'database', 'database_config', 3, NULL, '19c', '企业级关系型数据库', 22, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (17, 'MongoDB', 'database', 'database_config', 4, NULL, '7.0', '文档型 NoSQL 数据库', 23, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (18, 'Redis', 'database', 'database_config', 5, NULL, '7.2', '高性能缓存数据库', 24, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (19, 'SQL Server', 'database', 'database_config', 6, NULL, '2022', '微软企业级数据库', 25, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (20, 'Elasticsearch', 'database', 'database_config', 7, NULL, '8.x', '全文搜索引擎', 26, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (21, 'Spring Boot', 'other', NULL, NULL, 'spring-projects/spring-boot', '3.2.0', 'Spring Boot框架', 100, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (22, 'MyBatis-Plus', 'other', NULL, NULL, 'baomidou/mybatis-plus', '3.5.5', 'MyBatis增强工具', 101, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (23, 'Sa-Token', 'other', NULL, NULL, 'dromara/sa-token', '1.37.0', '轻量级Java权限认证框架', 102, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (24, 'Vue', 'other', NULL, NULL, 'vuejs/core', '3.4.0', 'Vue.js框架', 103, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');
INSERT INTO `tech_stack` VALUES (25, 'Naive UI', 'other', NULL, NULL, 'tusen-ai/naive-ui', '2.38.0', 'Vue 3组件库', 104, 1, 0, '2025-12-03 13:05:31', '2025-12-03 13:05:31');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码（加密存储）',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像URL',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-正常',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE,
  INDEX `idx_email`(`email` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1995800948647686147 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1995800948647686146, 'admin', '$2a$10$ZkJFE2MWI5T6oNPztg.yv.EVr6ArHkS72YsjFF1WCDdvqFQzyIc3a', NULL, 'admin', '/upload/4fbc7982-b786-4156-b6e8-384b4ec28bd2.jpg', 1, 0, '2025-12-02 18:23:21', '2025-12-03 19:11:29');

-- ----------------------------
-- Table structure for user_settings
-- ----------------------------
DROP TABLE IF EXISTS `user_settings`;
CREATE TABLE `user_settings`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '设置ID',
  `user_id` bigint UNSIGNED NOT NULL COMMENT '用户ID',
  `theme` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'light' COMMENT '主题：light-浅色，dark-深色',
  `language` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'zh-CN' COMMENT '语言',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_user_settings_user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户设置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_settings
-- ----------------------------

-- ----------------------------
-- Table structure for version_cache
-- ----------------------------
DROP TABLE IF EXISTS `version_cache`;
CREATE TABLE `version_cache`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '缓存ID',
  `tech_stack_id` bigint UNSIGNED NOT NULL COMMENT '技术栈ID',
  `github_repo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'GitHub仓库地址',
  `version_list` json NULL COMMENT '版本列表（JSON格式）',
  `latest_version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '最新版本号',
  `cache_time` datetime NOT NULL COMMENT '缓存时间',
  `expire_time` datetime NOT NULL COMMENT '过期时间',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_tech_stack_id`(`tech_stack_id` ASC) USING BTREE,
  INDEX `idx_github_repo`(`github_repo` ASC) USING BTREE,
  INDEX `idx_expire_time`(`expire_time` ASC) USING BTREE,
  CONSTRAINT `fk_version_cache_tech_stack_id` FOREIGN KEY (`tech_stack_id`) REFERENCES `tech_stack` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '版本缓存表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of version_cache
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
