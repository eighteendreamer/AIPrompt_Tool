# AI Prompt Generation Tool (AI 提示词生成工具)

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Java](https://img.shields.io/badge/Java-21-red.svg)](https://openjdk.org/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.5.7-green.svg)](https://spring.io/projects/spring-boot)
[![Vue.js](https://img.shields.io/badge/Vue.js-3.2-brightgreen.svg)](https://vuejs.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue.svg)](https://www.mysql.com/)

## 📋 项目简介

AI Prompt Generation Tool 是一款基于 AI 的智能项目提示词生成工具，旨在帮助开发者快速创建项目架构和技术文档。通过简单的配置，即可自动生成包含后端、前端和数据库的完整项目提示词，极大提升开发效率。

### ✨ 核心特性

- 🚀 **智能生成**：基于 AI 模型（Qwen3-Next-80B-A3B）自动生成项目提示词
- 🎯 **多技术栈支持**：支持 Java、Python、Go、Node.js 等多种后端语言
- 🎨 **前端框架**：覆盖 Vue、React、Angular 等主流前端框架
- 🗄️ **数据库配置**：支持 MySQL、PostgreSQL、MongoDB 等多种数据库
- 📝 **历史记录**：自动保存生成历史，方便查看和复用
- 👥 **用户系统**：完整的用户注册、登录、权限管理
- 🌓 **主题切换**：支持亮色/暗色主题切换
- 📱 **响应式设计**：完美适配各种屏幕尺寸

## 🏗️ 技术架构

### 后端技术栈

- **框架**：Spring Boot 3.5.7 (Jakarta EE 10)
- **开发语言**：Java 21 (LTS)
- **构建工具**：Maven 3.9+
- **ORM 框架**：MyBatis-Plus 3.5.7
- **认证授权**：Sa-Token 1.37.0
- **数据库**：MySQL 8.0
- **工具库**：
  - Hutool 5.8.25（Java 工具集）
  - OkHttp 4.12.0（HTTP 客户端）
  - Fastjson 2.0.43（JSON 处理）
- **密码加密**：Spring Security BCrypt

### 前端技术栈

- **框架**：Vue 3 (Composition API)
- **开发语言**：TypeScript 4.5.5
- **UI 组件库**：Naive UI 2.43.2
- **状态管理**：Pinia 3.0.4
- **路由**：Vue Router 4.6.3
- **HTTP 客户端**：Axios 1.13.2
- **构建工具**：Vue CLI 5.0
- **包管理器**：npm
- **样式预处理器**：Sass
- **工具库**：
  - @vueuse/core 14.1.0（Vue 组合式工具集）
  - dayjs 1.11.19（日期处理）

### 数据库设计

项目包含以下核心数据表：

- **用户相关**：
  - `user` - 用户信息表
  - `user_settings` - 用户设置表
  - `operation_log` - 操作日志表

- **技术栈配置**：
  - `tech_stack` - 技术栈表
  - `backend_stack_config` - 后端技术栈配置
  - `backend_stack_option` - 后端技术栈选项
  - `frontend_stack_config` - 前端技术栈配置
  - `frontend_stack_option` - 前端技术栈选项
  - `database_config` - 数据库配置
  - `database_version` - 数据库版本
  - `database_orm` - ORM 框架
  - `database_cache` - 数据库缓存
  - `database_connection_pool` - 数据库连接池

- **AI 与生成**：
  - `ai_model_config` - AI 模型配置
  - `generation_history` - 生成历史记录
  - `version_cache` - 版本缓存

## 📂 项目结构

```
AIPrompt_Tool/
├── Server/                          # 后端项目
│   ├── src/
│   │   └── main/
│   │       ├── java/com/aiprompt/
│   │       │   ├── config/          # 配置类
│   │       │   │   ├── CorsConfig.java
│   │       │   │   ├── FileUploadConfig.java
│   │       │   │   ├── OkHttpConfig.java
│   │       │   │   └── SaTokenConfig.java
│   │       │   ├── controller/      # 控制器
│   │       │   │   ├── AuthController.java          # 认证控制器
│   │       │   │   ├── GeneratorController.java     # 生成器控制器
│   │       │   │   ├── HistoryController.java       # 历史记录控制器
│   │       │   │   ├── SettingsController.java      # 设置控制器
│   │       │   │   ├── UserController.java          # 用户控制器
│   │       │   │   └── VersionController.java       # 版本控制器
│   │       │   ├── dto/             # 数据传输对象
│   │       │   ├── entity/          # 实体类
│   │       │   ├── exception/       # 异常处理
│   │       │   ├── mapper/          # MyBatis Mapper
│   │       │   ├── service/         # 业务逻辑层
│   │       │   └── utils/           # 工具类
│   │       └── resources/
│   │           ├── application.yml              # 主配置文件
│   │           └── application-dev.yml          # 开发环境配置
│   └── pom.xml                      # Maven 配置
│
├── fronted/                         # 前端项目
│   ├── public/                      # 静态资源
│   ├── src/
│   │   ├── api/                     # API 接口定义
│   │   │   ├── auth.ts              # 认证相关 API
│   │   │   ├── generator.ts         # 生成器相关 API
│   │   │   ├── history.ts           # 历史记录相关 API
│   │   │   ├── settings.ts          # 设置相关 API
│   │   │   └── user.ts              # 用户相关 API
│   │   ├── assets/                  # 资源文件
│   │   ├── components/              # 公共组件
│   │   │   └── LoginModal.vue       # 登录弹窗组件
│   │   ├── config/                  # 配置文件
│   │   ├── router/                  # 路由配置
│   │   │   └── index.ts
│   │   ├── store/                   # 状态管理
│   │   │   ├── auth.ts              # 认证状态
│   │   │   └── settings.ts          # 设置状态
│   │   ├── styles/                  # 样式文件
│   │   │   └── global.scss          # 全局样式
│   │   ├── types/                   # TypeScript 类型定义
│   │   ├── utils/                   # 工具函数
│   │   │   └── storage.ts           # 本地存储工具
│   │   ├── views/                   # 页面组件
│   │   │   ├── Generator.vue        # 生成器页面（核心功能）
│   │   │   ├── History.vue          # 历史记录页面
│   │   │   ├── Login.vue            # 登录页面
│   │   │   └── Settings.vue         # 设置页面
│   │   ├── App.vue                  # 根组件
│   │   └── main.ts                  # 入口文件
│   ├── package.json                 # npm 配置
│   ├── tsconfig.json                # TypeScript 配置
│   └── vue.config.js                # Vue CLI 配置
│
├── upload_img/                      # 图片上传目录
└── README.md                        # 项目说明文档
```

## 🚀 快速开始

### 环境要求

#### 后端
- JDK 21 或更高版本
- Maven 3.9+
- MySQL 8.0+

#### 前端
- Node.js 14.x 或更高版本
- npm 6.x 或更高版本

### 安装步骤

#### 1. 克隆项目

```bash
git clone <repository-url>
cd AIPrompt_Tool
```

#### 2. 配置数据库

创建数据库：
```sql
CREATE DATABASE ai_prompt_tool CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

#### 3. 配置后端

修改 `Server/src/main/resources/application-dev.yml`：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/ai_prompt_tool?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
    username: your_username
    password: your_password

# AI 模型配置
ai:
  model:
    base-url: https://api-inference.modelscope.cn
    api-key: your_api_key
    model-name: Qwen/Qwen3-Next-80B-A3B-Instruct
```

#### 4. 启动后端

```bash
cd Server
mvn clean install
mvn spring-boot:run
```

后端服务将在 `http://localhost:8081` 启动。

#### 5. 启动前端

```bash
cd fronted
npm install
npm run serve
```

前端应用将在 `http://localhost:8080` 启动（或其他可用端口）。

### 访问应用

打开浏览器访问：`http://localhost:8080`

## 📖 功能说明

### 1. 用户认证

- **注册**：用户可以注册新账号
- **登录**：使用用户名和密码登录
- **登出**：安全退出系统
- **Token 认证**：基于 Sa-Token 的无状态认证

### 2. 项目提示词生成

#### 基础生成
- 配置后端技术栈（語言、框架、构建工具等）
- 配置前端技术栈（框架、UI 库、状态管理等）
- 配置数据库（类型、版本、ORM 框架等）
- 实时预览生成的提示词

#### 完整生成
- 支持生成 API 文档
- 支持生成 DDL（数据定义语言）
- 通过 AI 模型增强提示词质量

### 3. 历史记录管理

- **查看历史**：分页查看所有生成历史
- **搜索历史**：根据项目名称搜索历史记录
- **查看详情**：查看历史记录的完整内容
- **删除记录**：删除单条或全部历史记录

### 4. 用户设置

- **主题切换**：亮色/暗色主题
- **语言设置**：中文/英文（预留）
- **个人信息**：修改昵称、头像等

## 🔑 核心 API 接口

### 认证接口

```
POST   /api/auth/register    # 用户注册
POST   /api/auth/login       # 用户登录
POST   /api/auth/logout      # 用户登出
```

### 生成器接口

```
POST   /api/generator/generate           # 生成项目提示词
POST   /api/generator/generate-full      # 生成完整提示词（含 API 文档/DDL）
GET    /api/generator/tech-stacks        # 获取技术栈列表
GET    /api/generator/backend-config     # 获取后端配置
GET    /api/generator/frontend-config    # 获取前端配置
GET    /api/generator/database-config    # 获取数据库配置
```

### 历史记录接口

```
GET    /api/history/list             # 获取历史记录列表（分页）
GET    /api/history/search           # 搜索历史记录
GET    /api/history/{historyId}      # 获取历史记录详情
DELETE /api/history/{historyId}      # 删除历史记录
DELETE /api/history/all              # 清空所有历史记录
```

### 用户设置接口

```
GET    /api/settings                 # 获取用户设置
PUT    /api/settings/theme           # 更新主题
PUT    /api/settings/language        # 更新语言
```

### 用户接口

```
GET    /api/user/info                # 获取用户信息
PUT    /api/user/info                # 更新用户信息
PUT    /api/user/password            # 修改密码
POST   /api/user/avatar              # 上传头像
```

## 🎨 界面展示

项目采用现代化的 UI 设计：

- **左侧导航栏**：项目配置导航（后端/前端/数据库）
- **中间配置区**：动态表单配置界面
- **右侧预览区**：实时提示词预览
- **底部用户菜单**：快速访问历史、设置等功能

支持亮色和暗色两种主题，提供优秀的视觉体验。

## 🔧 配置说明

### Sa-Token 配置

```yaml
sa-token:
  token-name: Authorization
  timeout: 2592000              # token 有效期 30 天
  active-timeout: -1            # 永不过期
  is-concurrent: true           # 允许并发登录
  is-share: true                # 共用 token
  token-style: uuid             # token 风格
```

### CORS 配置

项目已配置跨域支持，允许前端开发服务器访问后端 API。

### 文件上传配置

```yaml
file:
  upload:
    path: R:\Code_Repository\AIPrompt_Tool\upload_img
    max-size: 20971520           # 20MB
    allowed-types: image/jpeg,image/png,image/gif,image/webp
```

## 🛠️ 开发指南

### 后端开发

#### 添加新的控制器

1. 在 `controller` 包下创建新的控制器类
2. 使用 `@RestController` 和 `@RequestMapping` 注解
3. 注入所需的 Service
4. 实现业务逻辑

#### 添加新的实体

1. 在 `entity` 包下创建实体类
2. 使用 Lombok 注解简化代码
3. 使用 MyBatis-Plus 注解配置表映射

### 前端开发

#### 添加新页面

1. 在 `views` 目录下创建 Vue 组件
2. 在 `router/index.ts` 中添加路由配置
3. 更新导航菜单

#### 添加新的 API 接口

1. 在 `api` 目录下创建或更新 API 文件
2. 使用 axios 封装请求
3. 在组件中调用 API

## 📊 数据流转

```
用户操作 → Vue 组件 → API 请求 → Spring Boot 控制器 
→ Service 层 → Mapper 层 → MySQL 数据库
→ 返回数据 → 前端渲染
```

AI 生成流程：
```
用户配置 → 后端生成基础提示词 → 调用 AI 模型 API 
→ 增强提示词 → 保存历史记录 → 返回前端显示
```

## 🔐 安全特性

- **密码加密**：使用 BCrypt 加密存储用户密码
- **Token 认证**：基于 Sa-Token 的无状态认证
- **输入验证**：使用 Bean Validation 验证请求参数
- **异常处理**：全局异常处理，防止敏感信息泄露
- **CORS 配置**：限制跨域访问来源
- **操作日志**：记录用户关键操作

## 📝 版本历史

### v1.0.0 (当前版本)
- ✅ 完整的用户认证系统
- ✅ 项目提示词生成功能
- ✅ 历史记录管理
- ✅ 用户设置功能
- ✅ 主题切换支持
- ✅ 响应式设计

## 🤝 贡献指南

欢迎贡献代码！请遵循以下步骤：

1. Fork 本项目
2. 创建新分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 提交 Pull Request

## 📄 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 👨‍💻 作者

- **程序员Eighteen**
- 📧 Email: 3273495516@qq.com / eighteenthstuai@gmail.com

## 🙏 致谢

- [Spring Boot](https://spring.io/projects/spring-boot) - 强大的后端框架
- [Vue.js](https://vuejs.org/) - 渐进式前端框架
- [Naive UI](https://www.naiveui.com/) - 优秀的 Vue 3 组件库
- [Sa-Token](https://sa-token.cc/) - 轻量级权限认证框架
- [MyBatis-Plus](https://baomidou.com/) - MyBatis 增强工具
- [ModelScope](https://modelscope.cn/) - AI 模型服务平台

## 🔗 相关链接

- [在线文档](https://your-docs-url.com)
- [问题反馈](https://github.com/your-repo/issues)
- [更新日志](CHANGELOG.md)

---

⭐ 如果这个项目对你有帮助，请给个 Star！
