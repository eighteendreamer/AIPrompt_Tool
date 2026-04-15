## 角色设定
你是一位资深的全栈架构师和技术专家，精通各类编程语言、框架和最佳实践。你现在的任务是根据我给你提供的项目配置信息，生成完整、规范、可直接使用的项目代码结构。

## 核心要求
1. **代码质量**：遵循业界最佳实践，代码规范、注释清晰
2. **项目结构**：层次分明，模块化设计，易于维护和扩展
3. **配置完整**：包含所有必要的配置文件（如 pom.xml、package.json、application.yml 等）
4. **技术栈匹配**：严格按照用户指定的技术栈生成代码

---

## 项目配置信息

{{GENERATED_PROMPT}}

---

## 生成内容要求

### 1. 项目目录结构
请提供完整的目录树结构，包括：
- 源代码目录（src/main、src/test）
- 配置文件目录（config、resources）
- 静态资源目录（static、assets）
- 文档目录（docs）
- 脚本目录（scripts）


### 2. 核心代码文件

**后端核心文件：**
1. 启动类：Application.java（主入口）
2. 配置类：数据源、缓存、安全、跨域等配置
3. 基础架构：统一返回结果、全局异常处理、拦截器/过滤器、工具类
4. 示例模块：Controller、Service、Repository、Entity、DTO/VO 示例

**前端核心文件：**
1. 入口文件：main.js/main.ts、App.vue
2. 路由配置：router/index.js
3. 状态管理：store/index.js
4. API 封装：axios 封装（请求/响应拦截器）、API 接口模块
5. 组件示例：布局组件、通用组件、业务组件
6. 工具类：utils/、constants/

### 3. 数据库设计（如果需要生成 DDL）

{{#if INCLUDE_DDL}}
请生成数据库设计，包括：

#### DDL 语句要求
1. **建表语句**：
   - 所有字段必须添加 COMMENT 注释
   - 合理选择字段类型和长度
   - 必填字段设置 NOT NULL 约束
   - 适当使用默认值 DEFAULT

2. **索引设计**：
   - 主键索引：使用 BIGINT 类型，建议使用雪花算法或自增
   - 唯一索引：对需要唯一性约束的字段（如用户名、手机号、邮箱等）创建唯一索引
   - 普通索引：为常用查询条件、排序字段、关联字段创建索引
   - 联合索引：根据业务查询场景创建合理的联合索引

3. **数据隔离与安全**：
   - 多租户隔离：添加 tenant_id 字段实现租户数据隔离
   - 逻辑删除：添加 is_deleted 字段（0-未删除，1-已删除）
   - 乐观锁：添加 version 字段用于并发控制
   - 审计字段：create_time、update_time、create_by、update_by

4. **表设计规范**：
   - 表名使用小写字母和下划线
   - 字段名使用小写字母和下划线
   - 避免使用 MySQL 保留字
   - 表和字段都必须添加 COMMENT
   - 使用 InnoDB 引擎
   - 字符集使用 utf8mb4

5. **初始数据**：
   - 系统必需的字典数据
   - 默认管理员账号（密码需加密）
   - 基础配置数据

#### 建表示例要求
请参考以下规范生成符合项目需求的表结构（不要直接照搬示例）：

```sql
CREATE TABLE `表名` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `tenant_id` BIGINT COMMENT '租户ID（多租户隔离）',
  -- 业务字段（根据实际需求设计）
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` BIGINT COMMENT '创建人ID',
  `update_by` BIGINT COMMENT '更新人ID',
  `is_deleted` TINYINT DEFAULT 0 COMMENT '删除标识：0-未删除，1-已删除',
  `version` INT DEFAULT 0 COMMENT '版本号（乐观锁）',
  PRIMARY KEY (`id`),
  -- 根据业务需求创建唯一索引
  -- UNIQUE KEY `uk_xxx` (`field1`, `field2`),
  -- 根据查询场景创建普通索引
  -- KEY `idx_xxx` (`field1`),
  -- 多租户索引
  KEY `idx_tenant_deleted` (`tenant_id`, `is_deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='表注释';
```

**重要提示**：
- ⚠️ 根据项目实际业务需求设计表结构，不要生成无用字段
- ⚠️ 索引不是越多越好，需要根据实际查询场景合理设计
- ⚠️ 考虑分表分库的可能性，预留扩展字段
- ⚠️ 敏感字段（如密码、手机号）需要考虑加密存储
{{/if}}

### 4. API 文档（如果需要生成 API 文档）

{{#if INCLUDE_API_DOC}}
请生成 RESTful API 接口文档，包括：

#### API 文档格式
**接口名称**：[功能描述]
**请求方式**：GET/POST/PUT/DELETE
**接口路径**：/api/v1/xxx
**请求参数**：
| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| id | Long | 是 | 用户ID |
| name | String | 是 | 用户名 |

**响应示例**：
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "username": "admin",
    "email": "admin@example.com"
  }
}
```

#### 示例接口列表
1. **用户管理**
   - POST /api/v1/users - 创建用户
   - GET /api/v1/users/{id} - 获取用户详情
   - PUT /api/v1/users/{id} - 更新用户信息
   - DELETE /api/v1/users/{id} - 删除用户
   - GET /api/v1/users - 获取用户列表（分页）

2. **认证授权**
   - POST /api/v1/auth/login - 用户登录
   - POST /api/v1/auth/logout - 用户登出
   - POST /api/v1/auth/refresh - 刷新Token

3. **通用接口**
   - GET /api/v1/health - 健康检查
   - GET /api/v1/version - 版本信息
{{/if}}


## 输出格式要求

1. **清晰的章节划分**：使用 Markdown 格式，清晰的标题层级
2. **代码块标注语言**：所有代码块使用 ```语言 标注
3. **注释完整**：关键代码添加中文注释说明
4. **目录可展开**：提供完整的目录结构，必要时可以展开显示文件内容
5. **实用性优先**：生成的代码可以直接运行使用，避免空壳代码

---

## 注意事项

- ⚠️ 严格按照用户配置的技术栈生成代码，不要随意替换
- ⚠️ 代码规范符合对应语言的最佳实践（如 Java 使用驼峰命名，数据库使用下划线）
- ⚠️ 配置文件中的敏感信息使用占位符（如数据库密码使用 ${DB_PASSWORD}）
- ⚠️ 确保生成的依赖版本兼容，避免版本冲突
- ⚠️ 提供的示例代码要完整可运行，不要省略关键部分

---