<template>
  <!-- 登录弹窗 - 未登录时显示 -->
  <login-modal v-model:show="showLoginModal" />

  <div class="app-container">
    <!-- Toast 提示 -->
    <transition name="fade">
      <div v-if="toast.visible" class="toast">{{ toast.message }}</div>
    </transition>

    <!-- 左栏：项目导航 -->
    <div class="col-left">
      <div class="panel-header">
        <span>🚀 项目信息</span>
      </div>
      <div class="panel-body no-padding">
        <!-- 全局描述 -->
        <div class="global-desc-box">
          <div class="form-group mb-0">
            <label class="form-label">全局项目描述</label>
            <textarea 
              class="form-control" 
              v-model="userSelections.globalDesc" 
              rows="3" 
              placeholder="例如：开发一个在线商城后台...">
            </textarea>
          </div>
        </div>

        <div class="nav-group-title">项目方向</div>
        
        <div 
          v-for="tab in tabs" 
          :key="tab.key"
          :class="['nav-item', { active: currentTab === tab.key }]"
          @click="switchTab(tab.key)"
        >
          <span>{{ tab.label }}</span>
        </div>
      </div>

    </div>

    <!-- 中栏：配置表单 -->
    <div class="col-middle">
      <div class="panel-header">
        <span>{{ currentTabTitle }}</span>
      </div>
      <div class="panel-body">
        <form @submit.prevent>
          
          <!-- 后端配置表单 -->
          <div v-if="currentTab === 'backend'" class="fade-in">
            <!-- 语言选择 (核心联动) -->
            <div class="form-group">
              <label class="form-label">开发语言 (Language)</label>
              <select class="form-control" v-model="userSelections.backend.lang" @change="handleLangChange">
                <option v-for="lang in availableBackendLanguages" :key="lang" :value="lang">
                  {{ lang }}
                </option>
              </select>
            </div>

            <div class="form-group">
              <label class="form-label">项目名称</label>
              <input type="text" class="form-control" v-model="userSelections.backend.projName" placeholder="例如：demo-backend">
            </div>

            <!-- 动态字段：基于当前语言 -->
            <div class="form-group">
              <label class="form-label">框架 (Framework)</label>
              <select class="form-control" v-model="userSelections.backend.framework">
                <option v-for="opt in currentBackendConfig.frameworks" :key="opt" :value="opt">{{ opt }}</option>
              </select>
            </div>

            <div class="form-group">
              <label class="form-label">构建工具 (Build Tool)</label>
              <select class="form-control" v-model="userSelections.backend.build">
                <option v-for="opt in currentBackendConfig.buildTools" :key="opt" :value="opt">{{ opt }}</option>
              </select>
            </div>

            <div class="form-group">
              <label class="form-label">环境 (Environment)</label>
              <select class="form-control" v-model="userSelections.backend.env">
                <option v-for="opt in currentBackendConfig.envs" :key="opt" :value="opt">{{ opt }}</option>
              </select>
            </div>
            
            <!-- 显示后端语言状态信息 -->
            <div v-if="currentBackendConfig.status" class="db-remarks">
              <span class="remarks-icon">🎯</span>
              <span class="remarks-text">{{ currentBackendConfig.status }}</span>
            </div>
            
            <!-- 微服务注册中心 (Java独有) -->
            <div v-if="currentBackendConfig.microservicesEcosystem?.registryConfig?.length" class="form-group">
              <label class="form-label">☁️ 微服务注册中心</label>
              <select class="form-control" v-model="userSelections.backend.registryConfig">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.microservicesEcosystem.registryConfig" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- 微服务网关 (Java独有) -->
            <div v-if="currentBackendConfig.microservicesEcosystem?.gateway?.length" class="form-group">
              <label class="form-label">🚪 微服务网关</label>
              <select class="form-control" v-model="userSelections.backend.gateway">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.microservicesEcosystem.gateway" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- 微服务RPC (Go独有) -->
            <div v-if="currentBackendConfig.microservicesRpc?.length" class="form-group">
              <label class="form-label">🔌 微服务 RPC</label>
              <select class="form-control" v-model="userSelections.backend.microservicesRpc">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.microservicesRpc" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- 认证与安全 -->
            <div v-if="currentBackendConfig.authSecurity?.length" class="form-group">
              <label class="form-label">🔐 认证与安全</label>
              <select class="form-control" v-model="userSelections.backend.authSecurity">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.authSecurity" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- 消息与异步 -->
            <div v-if="currentBackendConfig.messagingAsync?.length || currentBackendConfig.taskQueueMessaging?.length" class="form-group">
              <label class="form-label">📨 消息与异步</label>
              <select class="form-control" v-model="userSelections.backend.messaging">
                <option value="">不使用</option>
                <option v-for="item in (currentBackendConfig.messagingAsync || currentBackendConfig.taskQueueMessaging)" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- API文档 -->
            <div v-if="currentBackendConfig.apiDocumentation?.length" class="form-group">
              <label class="form-label">📝 API 文档</label>
              <select class="form-control" v-model="userSelections.backend.apiDoc">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.apiDocumentation" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- 数据处理与AI (Python独有) -->
            <div v-if="currentBackendConfig.dataProcessingAI?.length" class="form-group">
              <label class="form-label">🤖 数据处理与 AI</label>
              <select class="form-control" v-model="userSelections.backend.dataProcessingAI">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.dataProcessingAI" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- ORM数据库 (Go独有) -->
            <div v-if="currentBackendConfig.ormDatabase?.length" class="form-group">
              <label class="form-label">🗄️ ORM 框架</label>
              <select class="form-control" v-model="userSelections.backend.ormFramework">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.ormDatabase" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
            
            <!-- 服务器部署 (Python独有) -->
            <div v-if="currentBackendConfig.serverDeployment?.length" class="form-group">
              <label class="form-label">🚀 服务器部署</label>
              <select class="form-control" v-model="userSelections.backend.serverDeployment">
                <option value="">不使用</option>
                <option v-for="item in currentBackendConfig.serverDeployment" :key="item" :value="item">{{ item }}</option>
              </select>
            </div>
          </div>

          <!-- 前端配置表单 -->
          <div v-else-if="currentTab === 'frontend'" class="fade-in">
            <div class="form-group">
              <label class="form-label">类型</label>
              <select class="form-control" v-model="userSelections.frontend.type" @change="handleFrontendTypeChange">
                <option v-for="type in availableFrontendTypes" :key="type" :value="type">{{ type }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">项目名称</label>
              <input type="text" class="form-control" v-model="userSelections.frontend.projName" placeholder="edu-web">
            </div>
            
            <div class="form-group">
              <label class="form-label">框架</label>
              <select class="form-control" v-model="userSelections.frontend.framework" @change="handleFrontendFrameworkChange">
                <option v-for="fw in currentFrontendFrameworks" :key="fw" :value="fw">{{ fw }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">构建工具</label>
              <select class="form-control" v-model="userSelections.frontend.buildTool">
                <option v-for="tool in currentFrontendBuildTools" :key="tool" :value="tool">{{ tool }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">包管理器</label>
              <select class="form-control" v-model="userSelections.frontend.packageManager">
                <option v-for="pm in currentFrontendPackageManagers" :key="pm" :value="pm">{{ pm }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">Node 环境</label>
              <select class="form-control" v-model="userSelections.frontend.nodeEnv">
                <option v-for="env in currentFrontendNodeEnvs" :key="env" :value="env">{{ env }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">UI 组件库</label>
              <select class="form-control" v-model="userSelections.frontend.ui">
                <option v-for="ui in currentFrontendUILibraries" :key="ui" :value="ui">{{ ui }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">状态管理</label>
              <select class="form-control" v-model="userSelections.frontend.stateManagement">
                <option value="">不使用</option>
                <option v-for="sm in currentFrontendStateManagement" :key="sm" :value="sm">{{ sm }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">CSS 技术栈</label>
              <select class="form-control" v-model="userSelections.frontend.cssStack">
                <option value="">不使用</option>
                <option v-for="css in currentFrontendCssStack" :key="css" :value="css">{{ css }}</option>
              </select>
            </div>
            
            <div class="form-group" v-if="currentFrontendSsrFrameworks.length > 0">
              <label class="form-label">SSR 框架</label>
              <select class="form-control" v-model="userSelections.frontend.ssrFramework">
                <option value="">不使用</option>
                <option v-for="ssr in currentFrontendSsrFrameworks" :key="ssr" :value="ssr">{{ ssr }}</option>
              </select>
            </div>
          </div>

          <!-- 数据库配置表单 -->
          <div v-else-if="currentTab === 'database'" class="fade-in">
            <div class="form-group">
              <label class="form-label">数据库类型</label>
              <select class="form-control" v-model="userSelections.database.dbType" @change="handleDbTypeChange">
                <option v-for="dbType in availableDatabaseTypes" :key="dbType" :value="dbType">{{ dbType }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">版本</label>
              <select class="form-control" v-model="userSelections.database.version">
                <option v-for="ver in currentDbVersions" :key="ver" :value="ver">{{ ver }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">ORM 框架</label>
              <select class="form-control" v-model="userSelections.database.orm">
                <option v-for="orm in currentDbOrmOptions" :key="orm" :value="orm">{{ orm }}</option>
              </select>
            </div>
            
            <div class="form-group">
              <label class="form-label">备注</label>
              <input type="text" class="form-control" v-model="userSelections.database.desc" placeholder="读写分离...">
            </div>
            
            <!-- 显示数据库备注 -->
            <div v-if="currentDatabaseConfig.remarks" class="db-remarks">
              <span class="remarks-icon">💡</span>
              <span class="remarks-text">{{ currentDatabaseConfig.remarks }}</span>
            </div>
            
            <!-- 默认连接信息自动提供 -->
            <div v-if="currentDatabaseConfig.defaultConnection" class="db-info-box" style="background-color: #e8f5e9; border-color: #4caf50;">
              <div class="info-title" style="color: #2e7d32;">🔌 默认连接信息（自动填充）</div>
              <div class="info-item">
                <span class="info-label">地址：</span>
                <span class="info-value">{{ currentDatabaseConfig.defaultConnection.address }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">用户：</span>
                <span class="info-value">{{ currentDatabaseConfig.defaultConnection.user }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">密码：</span>
                <span class="info-value">{{ currentDatabaseConfig.defaultConnection.password }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">默认Schema：</span>
                <span class="info-value">{{ currentDatabaseConfig.defaultConnection.defaultSchema }}</span>
              </div>
            </div>
            
            <!-- 兼容缓存 - 单选 -->
            <div v-if="currentDatabaseConfig.compatibleCaching?.length" class="db-info-box">
              <div class="info-title">📦 兼容缓存</div>
              <div class="info-tags">
                <label v-for="cache in currentDatabaseConfig.compatibleCaching" :key="cache" class="radio-tag">
                  <input type="radio" :value="cache" v-model="userSelections.database.selectedCache" name="cache">
                  {{ cache }}
                </label>
              </div>
            </div>
            
            <!-- 连接池 - 单选 -->
            <div v-if="currentDatabaseConfig.connectionPools?.length" class="db-info-box">
              <div class="info-title">🔄 连接池</div>
              <div class="info-tags">
                <label v-for="pool in currentDatabaseConfig.connectionPools" :key="pool" class="radio-tag">
                  <input type="radio" :value="pool" v-model="userSelections.database.selectedPool" name="pool">
                  {{ pool }}
                </label>
              </div>
            </div>
          </div>
        </form>
      </div>
    </div>

    <!-- 右栏：预览 -->
    <div class="col-right">
      <div class="panel-header">
        <span>📝 提示词预览</span>
        <button class="btn-copy" @click="openGenerateDialog">生成完整提示词</button>
      </div>
      <div class="preview-container">
        <textarea class="preview-textarea" v-model="promptOutput"></textarea>
        <div class="status-bar">
          <span>{{ lastUpdatedText }}</span>
          <span>{{ storageStatus }}</span>
        </div>
      </div>
    </div>

    <!-- 生成完整提示词弹窗 -->
    <n-modal v-model:show="showGenerateDialog" preset="card" title="生成完整提示词" style="width: 500px;">
      <n-space vertical :size="16">
        <n-checkbox v-model:checked="generateOptions.includeApi">是否生成项目API文档</n-checkbox>
        <n-checkbox v-model:checked="generateOptions.includeDdl">是否生成DDL</n-checkbox>
      </n-space>
      <template #footer>
        <n-space justify="end">
          <n-button @click="showGenerateDialog = false">取消</n-button>
          <n-button type="primary" @click="handleGenerate" :loading="isGenerating">生成提示词</n-button>
        </n-space>
      </template>
    </n-modal>

    <!-- 完整提示词显示弹窗 -->
    <n-modal v-model:show="showFullPromptDialog" preset="card" title="✅ 完整提示词已生成" style="width: 90%; max-width: 1200px;">
      <div class="full-prompt-container">
        <pre class="full-prompt-content">{{ fullPromptContent }}</pre>
      </div>
      <template #footer>
        <n-space justify="end">
          <n-button @click="showFullPromptDialog = false">关闭</n-button>
          <n-button type="primary" @click="copyFullPrompt">📋 一键复制</n-button>
        </n-space>
      </template>
    </n-modal>
  </div>
</template>

<script setup>
import { ref, onMounted, computed, reactive, watch, inject } from 'vue'
import { NModal, NSpace, NCheckbox, NButton, useMessage } from 'naive-ui'
import { generateFullPrompt, getBackendConfig, getFrontendConfig, getDatabaseConfig } from '@/api/generator'
import { useAuthStore } from '@/store/auth'
import LoginModal from '@/components/LoginModal.vue'

// ... existing code ...
const STORAGE_KEY = 'ai_prompt_gen_vue_v1';

// 认证
const authStore = useAuthStore()
const showLoginModal = ref(false)

// 注入登录弹窗的回调设置函数
const setLoginModalCallback = inject('setLoginModalCallback', null)

// 在 onMounted 中注册登录弹窗的回调
onMounted(() => {
  // 注册一个函数，用户点击登录时会调用
  if (setLoginModalCallback) {
    setLoginModalCallback(() => {
      showLoginModal.value = true
    })
  }
})

// ... existing code ...
const backendLangConfig = ref({});

// 前端配置将从后端API获取
const frontendConfig = ref({});

// 数据库配置将从后端API获取
const databaseConfig = ref({});


const tabs = [
  { key: 'backend', label: '💻 后端开发 (Backend)' },
  { key: 'frontend', label: '🎨 前端开发 (Frontend)' },
  { key: 'database', label: '🗄️ 数据库 (Database)' }
];

// --- 响应式状态 ---
const currentTab = ref('backend');
const promptOutput = ref('正在生成默认提示词...');
const lastUpdatedText = ref('等待生成');
const storageStatus = ref('本地存储: 未检测');

const toast = reactive({
  visible: false,
  message: ''
});

const message = useMessage()
const showGenerateDialog = ref(false)
const showFullPromptDialog = ref(false)
const isGenerating = ref(false)
const fullPromptContent = ref('')
const generateOptions = reactive({
  includeApi: false,
  includeDdl: false
})

// 注入历史弹窗 ref
const historyModalRef = inject('historyModalRef', null)

// 默认值工厂函数
const createDefaultSelections = () => ({
  globalDesc: '',
  backend: { 
    lang: 'Java', 
    projName: '', 
    framework: 'Spring Boot 3 (Jakarta EE 10 based)', 
    build: 'Maven 3.9+', 
    env: 'JDK 21 (LTS - Recommended)',
    registryConfig: '',
    gateway: '',
    microservicesRpc: '',
    authSecurity: '',
    messaging: '',
    apiDoc: '',
    dataProcessingAI: '',
    ormFramework: '',
    serverDeployment: ''
  },
  frontend: {
    type: 'Web/H5',
    projName: '',
    framework: 'Vue 3 (Composition API)',
    buildTool: 'Vite (Rollup based)',
    packageManager: 'pnpm (Recommended)',
    nodeEnv: '20.x (Active LTS)',
    ui: 'Element Plus',
    stateManagement: '',
    cssStack: '',
    ssrFramework: ''
  },
  database: {
    dbType: 'MySQL',
    version: '8.0 (LTS)',
    orm: 'MyBatis',
    desc: '',
    selectedCache: '',
    selectedPool: ''
  }
});

const userSelections = reactive(createDefaultSelections());

// 监听 userSelections 的变化，实时更新提示词
watch(
  () => userSelections,
  () => {
    generatePrompt()
  },
  { deep: true }
)

// --- 计算属性 ---

const currentTabTitle = computed(() => {
  const map = { backend: '后端开发配置', frontend: '前端开发配置', database: '数据库配置' };
  return map[currentTab.value];
});

// 可用的后端语言列表
const availableBackendLanguages = computed(() => {
  return Object.keys(backendLangConfig.value);
});

// 可用的前端类型列表
const availableFrontendTypes = computed(() => {
  return Object.keys(frontendConfig.value);
});

// 可用的数据库类型列表
const availableDatabaseTypes = computed(() => {
  return Object.keys(databaseConfig.value);
});

const currentBackendConfig = computed(() => {
  return backendLangConfig.value[userSelections.backend.lang] || backendLangConfig.value['Java'] || {};
});

// 当前数据库配置
const currentDatabaseConfig = computed(() => {
  return databaseConfig.value[userSelections.database.dbType] || databaseConfig.value['MySQL'] || {};
});

// 当前数据库的版本选项
const currentDbVersions = computed(() => {
  return currentDatabaseConfig.value.versions || [];
});

// 当前数据库的ORM框架选项（根据后端语言）
const currentDbOrmOptions = computed(() => {
  const backendLang = userSelections.backend.lang;
  const ormFrameworks = currentDatabaseConfig.value.ormFrameworks || {};
  
  // 尝试匹配后端语言
  if (ormFrameworks[backendLang]) {
    return ormFrameworks[backendLang];
  }
  
  // 如果没有匹配，返回第一个可用的语言的ORM
  const firstLang = Object.keys(ormFrameworks)[0];
  return firstLang ? ormFrameworks[firstLang] : ['无'];
});

// 当前前端配置
const currentFrontendConfig = computed(() => {
  return frontendConfig.value[userSelections.frontend.type] || frontendConfig.value['Web/H5'] || {};
});

// 当前前端的框架选项
const currentFrontendFrameworks = computed(() => {
  return currentFrontendConfig.value.frameworks || [];
});

// 当前前端的构建工具选项
const currentFrontendBuildTools = computed(() => {
  return currentFrontendConfig.value.buildTools || [];
});

// 当前前端的包管理器选项
const currentFrontendPackageManagers = computed(() => {
  return currentFrontendConfig.value.packageManagers || [];
});

// 当前前端的Node环境选项
const currentFrontendNodeEnvs = computed(() => {
  return currentFrontendConfig.value.nodeEnvs || [];
});

// 当前前端的UI库选项（根据框架）
const currentFrontendUILibraries = computed(() => {
  const framework = userSelections.frontend.framework;
  const uiLibs = currentFrontendConfig.value.uiLibraries;
  
  // 如果UI库是对象（根据框架分类）
  if (typeof uiLibs === 'object' && !Array.isArray(uiLibs)) {
    return uiLibs[framework] || Object.values(uiLibs)[0] || [];
  }
  
  // 如果UI库是数组（所有框架通用）
  return uiLibs || [];
});

// 当前前端的状态管理选项（根据框架）
const currentFrontendStateManagement = computed(() => {
  const framework = userSelections.frontend.framework;
  const stateMgmt = currentFrontendConfig.value.stateManagement;
  
  // 如果状态管理是对象（根据框架分类）
  if (typeof stateMgmt === 'object' && !Array.isArray(stateMgmt)) {
    return stateMgmt[framework] || Object.values(stateMgmt)[0] || [];
  }
  
  // 如果状态管理是数组（所有框架通用）
  return stateMgmt || [];
});

// 当前前端的CSS技术栈选项
const currentFrontendCssStack = computed(() => {
  return currentFrontendConfig.value.cssStack || [];
});

// 当前前端的SSR框架选项
const currentFrontendSsrFrameworks = computed(() => {
  return currentFrontendConfig.value.ssrFrameworks || [];
});

// --- 方法定义 ---

const switchTab = (key) => {
  currentTab.value = key;
};

const showToast = (msg) => {
  toast.message = msg;
  toast.visible = true;
  setTimeout(() => {
    toast.visible = false;
  }, 2000);
};

// 处理后端语言切换：重置不兼容的选项
const handleLangChange = () => {
  const config = currentBackendConfig.value;
  userSelections.backend.framework = config.frameworks[0];
  userSelections.backend.build = config.buildTools[0];
  userSelections.backend.env = config.envs[0];
  userSelections.backend.registryConfig = '';
  userSelections.backend.gateway = '';
  userSelections.backend.microservicesRpc = '';
  userSelections.backend.authSecurity = '';
  userSelections.backend.messaging = '';
  userSelections.backend.apiDoc = '';
  userSelections.backend.dataProcessingAI = '';
  userSelections.backend.ormFramework = '';
  userSelections.backend.serverDeployment = '';
  
  // 同时更新数据库的ORM框架（因为后端语言变了）
  handleDbTypeChange();
};

// 处理前端类型切换：重置不兼容的选项
const handleFrontendTypeChange = () => {
  const config = currentFrontendConfig.value;
  userSelections.frontend.framework = config.frameworks[0] || '';
  userSelections.frontend.buildTool = config.buildTools[0] || '';
  userSelections.frontend.packageManager = config.packageManagers[0] || '';
  userSelections.frontend.nodeEnv = config.nodeEnvs[0] || '';
  userSelections.frontend.stateManagement = '';
  userSelections.frontend.cssStack = '';
  userSelections.frontend.ssrFramework = '';
  
  // 更新UI库
  handleFrontendFrameworkChange();
};

// 处理前端框架切换：更新UI库和状态管理选项
const handleFrontendFrameworkChange = () => {
  const uiLibs = currentFrontendUILibraries.value;
  const stateMgmt = currentFrontendStateManagement.value;
  
  userSelections.frontend.ui = uiLibs[0] || '';
  userSelections.frontend.stateManagement = stateMgmt[0] || '';
};

// 处理数据库类型切换：重置版本和ORM
const handleDbTypeChange = () => {
  const config = currentDatabaseConfig.value;
  // 设置默认版本
  userSelections.database.version = config.versions[0] || '';
  // 设置默认ORM
  userSelections.database.orm = currentDbOrmOptions.value[0] || '无';
};

const generatePrompt = () => {
  const now = new Date().toLocaleTimeString();
  const s = userSelections;

  let p = `>>> 角色设定：资深架构师。请根据以下配置生成项目结构代码。\n\n`;
  p += `【1. 全局描述】\n${s.globalDesc || '（未填写）'}\n\n`;

  // 后端部分
  const b = s.backend;
  if (b.projName || b.lang) {
    p += `【2. 后端 (${b.lang})】\n`;
    p += `- Name: ${b.projName}\n`;
    p += `- Framework: ${b.framework}\n`;
    p += `- Build: ${b.build}\n`;
    p += `- Env: ${b.env}\n`;
    
    // 添加选中的额外配置
    if (b.registryConfig) {
      p += `- Registry Config: ${b.registryConfig}\n`;
    }
    if (b.gateway) {
      p += `- Gateway: ${b.gateway}\n`;
    }
    if (b.microservicesRpc) {
      p += `- Microservices RPC: ${b.microservicesRpc}\n`;
    }
    if (b.authSecurity) {
      p += `- Auth & Security: ${b.authSecurity}\n`;
    }
    if (b.messaging) {
      p += `- Messaging: ${b.messaging}\n`;
    }
    if (b.apiDoc) {
      p += `- API Doc: ${b.apiDoc}\n`;
    }
    if (b.dataProcessingAI) {
      p += `- Data Processing & AI: ${b.dataProcessingAI}\n`;
    }
    if (b.ormFramework) {
      p += `- ORM Framework: ${b.ormFramework}\n`;
    }
    if (b.serverDeployment) {
      p += `- Server Deployment: ${b.serverDeployment}\n`;
    }
    
    p += `\n`;
  }

  // 前端部分
  const f = s.frontend;
  if (f.type) {
    p += `【3. 前端】\n`;
    p += `- Type: ${f.type}\n`;
    p += `- Name: ${f.projName}\n`;
    p += `- Framework: ${f.framework}\n`;
    p += `- Build Tool: ${f.buildTool}\n`;
    p += `- Package Manager: ${f.packageManager}\n`;
    p += `- Node Env: ${f.nodeEnv}\n`;
    p += `- UI: ${f.ui}\n`;
    if (f.stateManagement) {
      p += `- State Management: ${f.stateManagement}\n`;
    }
    if (f.cssStack) {
      p += `- CSS Stack: ${f.cssStack}\n`;
    }
    if (f.ssrFramework) {
      p += `- SSR Framework: ${f.ssrFramework}\n`;
    }
    p += `\n`;
  }

  // 数据库部分
  const d = s.database;
  if (d.dbType) {
    p += `【4. 数据库】\n`;
    p += `- Type: ${d.dbType} ${d.version}\n`;
    p += `- ORM: ${d.orm}\n`;
    p += `- Desc: ${d.desc}\n`;

    // 自动填充默认连接信息
    const dbConfig = databaseConfig.value[d.dbType];
    if (dbConfig && dbConfig.defaultConnection) {
      p += `\n  **默认连接信息：**\n`;
      p += `  - Address: ${dbConfig.defaultConnection.address}\n`;
      p += `  - User: ${dbConfig.defaultConnection.user}\n`;
      p += `  - Password: ${dbConfig.defaultConnection.password}\n`;
      p += `  - Default Schema: ${dbConfig.defaultConnection.defaultSchema}\n`;
    }
    
    // 填充选中的缓存
    if (d.selectedCache) {
      p += `\n  **专选缓存：** ${d.selectedCache}\n`;
    }
    
    // 填充选中的连接池
    if (d.selectedPool) {
      p += `\n  **专选连接池：** ${d.selectedPool}\n`;
    }
    
    p += `\n`;
  }
  
  promptOutput.value = p;
  lastUpdatedText.value = "已更新: " + now;
};

const copyPrompt = async () => {
  try {
    await navigator.clipboard.writeText(promptOutput.value);
    showToast("📋 已复制到剪贴板");
  } catch (err) {
    showToast("❌ 复制失败");
  }
};

const openGenerateDialog = () => {
  if (!promptOutput.value || promptOutput.value === '请在中间配置详情并点击“确定生成”...') {
    message.warning('请先生成提示词')
    return
  }
  showGenerateDialog.value = true
}

const handleGenerate = async () => {
  try {
    isGenerating.value = true
    
    // 读取公共提示词模板
    const promptTemplate = await fetchPromptTemplate()
    
    // 替换占位符，填充用户生成的配置
    let finalPrompt = promptTemplate.replace('{{GENERATED_PROMPT}}', promptOutput.value)
    
    // 根据用户选择处理条件块
    if (!generateOptions.includeDdl) {
      // 删除 DDL 相关内容
      finalPrompt = finalPrompt.replace(/{{#if INCLUDE_DDL}}[\s\S]*?{{\/if}}/g, '')
    } else {
      // 保留内容，删除标签
      finalPrompt = finalPrompt.replace(/{{#if INCLUDE_DDL}}/g, '')
      finalPrompt = finalPrompt.replace(/{{\/if}}/g, '')
    }
    
    if (!generateOptions.includeApi) {
      // 删除 API 文档相关内容
      finalPrompt = finalPrompt.replace(/{{#if INCLUDE_API_DOC}}[\s\S]*?{{\/if}}/g, '')
    } else {
      // 保留内容，删除标签
      finalPrompt = finalPrompt.replace(/{{#if INCLUDE_API_DOC}}/g, '')
      finalPrompt = finalPrompt.replace(/{{\/if}}/g, '')
    }
    
    // 输出到控制台
    console.log('='.repeat(80))
    console.log('生成的完整提示词：')
    console.log('='.repeat(80))
    console.log(finalPrompt)
    console.log('='.repeat(80))
    console.log(`总字符数：${finalPrompt.length}`)
    console.log(`包含API文档：${generateOptions.includeApi ? '是' : '否'}`)
    console.log(`包含DDL：${generateOptions.includeDdl ? '是' : '否'}`)
    console.log('='.repeat(80))
    
    const params = {
      promptContent: finalPrompt,
      includeApiDoc: generateOptions.includeApi,
      includeDdl: generateOptions.includeDdl,
      projectInfo: userSelections
    }
    
    const result = await generateFullPrompt(params)

    // 保存后端返回的 AI 优化后的完整提示词
    // promptContent 包含 AI 优化后的基础提示词
    // 如果有 DDL 或 API 文档，需要手动拼接
    let aiGeneratedPrompt = result.promptContent || finalPrompt

    // 如果生成了 DDL，追加到完整提示词
    if (result.ddlContent) {
      aiGeneratedPrompt += '\n\n## 数据库DDL\n\n' + result.ddlContent
    }

    // 如果生成了 API 文档，追加到完整提示词
    if (result.apiDocContent) {
      aiGeneratedPrompt += '\n\n## API接口文档\n\n' + result.apiDocContent
    }

    fullPromptContent.value = aiGeneratedPrompt
    
    // 显示成功消息，点击后打开完整提示词弹窗
    message.success('✅ 完整提示词已生成，点击查看', {
      duration: 5000,
      onClose: () => {
        showFullPromptDialog.value = true
      }
    })
    
    // 直接打开弹窗
    setTimeout(() => {
      showFullPromptDialog.value = true
    }, 500)
    
    // 通知历史记录刷新
    if (historyModalRef?.value?.refreshHistory) {
      historyModalRef.value.refreshHistory()
    }
    
  } catch (error) {
    console.error('生成失败：', error)
    message.error(error.message || '生成失败')
  } finally {
    // 不论成功或失败，都要关闭生成弹窗并恢复预览提示词为默认状态
    showGenerateDialog.value = false
    isGenerating.value = false
    resetToDefault()
  }
}

// 重置为默认状态
const resetToDefault = () => {
  // 重置用户选择
  Object.assign(userSelections, createDefaultSelections())
  
  // 重置生成选项
  generateOptions.includeApi = false
  generateOptions.includeDdl = false
  
  // 重新生成默认提示词
  generatePrompt()
  
  // 显示提示
  message.info('配置已重置为默认状态')
}

// 复制完整提示词
const copyFullPrompt = async () => {
  try {
    await navigator.clipboard.writeText(fullPromptContent.value)
    message.success('📋 已复制到剪贴板')
  } catch (err) {
    message.error('复制失败')
  }
}

// 获取公共提示词模板
const fetchPromptTemplate = async () => {
  try {
    const response = await fetch('/prompt-template.md')
    if (!response.ok) {
      throw new Error('无法加载提示词模板')
    }
    return await response.text()
  } catch (error) {
    // 如果无法加载模板，使用默认模板
    console.error('加载模板失败，使用默认模板', error)
    return getDefaultPromptTemplate()
  }
}

// 默认提示词模板（作为后备）
const getDefaultPromptTemplate = () => {
  return `# AI 项目代码生成提示词

## 角色设定
你是一位资深的全栈架构师和技术专家，精通各类编程语言、框架和最佳实践。

## 项目配置信息

{{GENERATED_PROMPT}}

---

请根据以上配置生成完整的项目代码结构、配置文件和文档。`
}

const saveConfig = () => {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(userSelections));
  storageStatus.value = "本地存储: 已保存";
  showToast("✅ 配置已保存");
};

const loadConfig = () => {
  const saved = localStorage.getItem(STORAGE_KEY);
  if (saved) {
    try {
      const parsed = JSON.parse(saved);
      // 深度合并，防止新字段缺失
      Object.assign(userSelections, parsed);
      storageStatus.value = "本地存储: 已加载";
      // 自动生成一次预览
      generatePrompt();
    } catch (e) {
      console.error("Load failed", e);
    }
  } else {
    storageStatus.value = "本地存储: 无存档";
  }
};

const clearConfig = () => {
  if(confirm("确定要清空本地保存的配置并重置吗？")) {
    localStorage.removeItem(STORAGE_KEY);
    Object.assign(userSelections, createDefaultSelections());
    storageStatus.value = "本地存储: 无存档";
    promptOutput.value = "已重置...";
    showToast("🗑️ 配置已重置");
  }
};

// --- 生命周期 ---
onMounted(async () => {
  // 加载配置数据
  await loadConfigData();
  
  // 加载用户保存的配置
  loadConfig();
  
  // 页面加载时自动生成一次提示词
  generatePrompt();
});

// 从后端加载配置数据（支持自动重试）
const loadConfigData = async () => {
  const maxRetries = 10; // 最多重试10次
  const retryDelay = 1000; // 每次重试间隔 1000ms
  let lastError = null;
  let loadingMsg = null;
  
  for (let attempt = 1; attempt <= maxRetries; attempt++) {
    try {
      if (attempt === 1) {
        loadingMsg = message.loading('正在加载配置数据...', { duration: 0 });
      }
      
      // 并发加载三种配置
      const [backendData, frontendData, databaseData] = await Promise.all([
        getBackendConfig(),
        getFrontendConfig(),
        getDatabaseConfig()
      ]);
      
      // 处理后端数据：字段名映射
      const processedBackendData = {};
      if (backendData) {
        Object.keys(backendData).forEach(lang => {
          const config = backendData[lang];
          processedBackendData[lang] = {
            status: config.status,
            // 字段名映射：后端返回的字段名转换为前端期望的字段名
            frameworks: config.coreFrameworks || [],
            envs: config.versions || [], // 环境使用versions字段
            buildTools: config.buildTools || [],
            versions: config.versions || [], // 保持versions以支持不同用途
            // 其他字段保持原样
            microservicesEcosystem: config.microservicesEcosystem,
            deploymentServer: config.deploymentServer,
            authSecurity: config.authSecurity,
            messagingAsync: config.messagingAsync,
            apiDocumentation: config.apiDocumentation,
            dataProcessingAI: config.dataProcessingAI,
            ormDatabase: config.ormDatabase,
            serverDeployment: config.serverDeployment,
            microservicesRpc: config.microservicesRpc,
            messaging: config.messaging,
            runtime: config.runtime,
            taskMessaging: config.taskMessaging,
            taskQueueMessaging: config.taskQueueMessaging,
            packageEnvManagement: config.packageEnvManagement,
            coreFrameworks: config.coreFrameworks,
            microservices: config.microservices,
            deployment: config.deployment,
            runtimeExtensions: config.runtimeExtensions,
            dependencyManagement: config.dependencyManagement,
            buildPackage: config.buildPackage
          };
        });
      }
      
      // 更新配置数据
      backendLangConfig.value = processedBackendData || {};
          
      const processedFrontendData = {};
      if (frontendData) {
        Object.keys(frontendData).forEach(type => {
          const config = frontendData[type];
          processedFrontendData[type] = {
            ...config,
            frameworks: config.coreFrameworks || [],
            nodeEnvs: config.nodeEnvironments || []
          };
        });
      }
          
      frontendConfig.value = processedFrontendData || {};
      databaseConfig.value = databaseData || {};
      
      if (loadingMsg) loadingMsg.destroy();
      console.log('配置数据加载成功:', {
        backend: Object.keys(backendLangConfig.value).length,
        frontend: Object.keys(frontendConfig.value).length,
        database: Object.keys(databaseConfig.value).length
      });
      
      return true; // 成功加载，退出重试循环
    } catch (error) {
      lastError = error;
      console.error(`配置数据加载失败 (尝试 ${attempt}/${maxRetries}):`, error);
      
      if (attempt < maxRetries) {
        // 还有重试次数，等待后重试
        await new Promise(resolve => setTimeout(resolve, retryDelay));
      }
    }
  }
  
  // 所有重试都失败
  if (loadingMsg) loadingMsg.destroy();
  console.error('配置数据加载最终失败:', lastError);
  message.error('加载配置数据失败，将使用默认配置。请检查后端服务是否正常运行');
  return false; // 返回 false 表示加载失败，但仍继续初始化
};

</script>

<style scoped>
/* 变量定义 */
.app-container {
  --primary-color: #e74c3c;
  --primary-hover: #c0392b;

  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
  background-color: var(--bg-color);
  height: 100vh;
  display: flex;
  color: var(--text-color);
  overflow: hidden;
  width: 100%;
  transition: background-color 0.3s, color 0.3s;
}

/* 布局 */
.col-left {
  width: 300px;
  background: var(--card-bg);
  border-right: 1px solid var(--border-color);
  display: flex;
  flex-direction: column;
  flex-shrink: 0;
  z-index: 2;
  transition: background-color 0.3s, border-color 0.3s;
}

.col-middle {
  flex: 1;
  background: var(--card-bg);
  border-right: 1px solid var(--border-color);
  display: flex;
  flex-direction: column;
  min-width: 400px;
  z-index: 1;
  transition: background-color 0.3s, border-color 0.3s;
}

.col-right {
  width: 600px;
  background: var(--input-bg);
  display: flex;
  flex-direction: column;
  flex-shrink: 0;
  transition: background-color 0.3s;
}

/* 头部 */
.panel-header {
  height: 60px;
  padding: 0 20px;
  display: flex;
  align-items: center;
  font-weight: 600;
  font-size: 16px;
  color: var(--primary-color);
  flex-shrink: 0;
}

.panel-body {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
}
.panel-body.no-padding {
  padding: 0;
}

/* 左侧组件 */
.global-desc-box {
  padding: 20px;
}

.nav-group-title {
  font-size: 12px;
  padding: 20px 20px 10px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  font-weight: 700;
}

.nav-item {
  padding: 12px 20px;
  cursor: pointer;
  transition: all 0.2s;
  border-left: 4px solid transparent;
  font-size: 14px;
  display: flex;
  align-items: center;
}

.nav-item {
  color: var(--text-color);
}

.nav-item:hover {
  background-color: var(--hover-bg);
  color: var(--primary-color);
}

.nav-item.active {
  background-color: var(--active-bg);
  border-left-color: var(--primary-color);
  color: var(--primary-color);
  font-weight: 500;
}

/* 表单组件 */
.form-group {
  margin-bottom: 20px;
}
.form-group.mb-0 {
  margin-bottom: 0;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-size: 14px;
  font-weight: 500;
  color: var(--text-color);
}

.form-control {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid var(--border-color);
  border-radius: 6px;
  font-size: 14px;
  background: var(--card-bg);
  color: var(--text-color);
  box-sizing: border-box; /* 重要 */
  transition: background-color 0.3s, border-color 0.3s, color 0.3s;
}
textarea.form-control {
  resize: vertical;
}

.form-control:focus {
  border-color: var(--primary-color);
  box-shadow: 0 0 0 2px rgba(231, 76, 60, 0.1);
  outline: none;
}

/* 确定按钮 */
.btn-confirm {
  display: block;
  width: 100%;
  padding: 12px;
  background: var(--primary-color);
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 15px;
  font-weight: 500;
  cursor: pointer;
  margin-top: 30px;
  transition: background 0.2s;
}
.btn-confirm:hover {
  background: var(--primary-hover);
}

/* 预览区域 */
.btn-copy {
  margin-left: auto;
  font-size: 12px;
  padding: 6px 12px;
  border: 1px solid var(--border-color);
  background: var(--card-bg);
  border-radius: 4px;
  cursor: pointer;
  color: var(--text-secondary);
  transition: background-color 0.3s, border-color 0.3s, color 0.3s;
}
.btn-copy:hover {
  background: var(--hover-bg);
}

.preview-container {
  height: 100%;
  display: flex;
  flex-direction: column;
}

.preview-textarea {
  flex: 1;
  width: 100%;
  border: none;
  resize: none;
  padding: 25px;
  font-family: "Menlo", "Monaco", monospace;
  font-size: 14px;
  line-height: 1.6;
  color: var(--text-color);
  background: var(--input-bg);
  box-sizing: border-box;
  outline: none;
  transition: background-color 0.3s, color 0.3s;
}

.status-bar {
  padding: 10px 20px;
  font-size: 12px;
  color: var(--text-secondary);
  border-top: 1px solid var(--border-color);
  transition: border-color 0.3s, color 0.3s;
  display: flex;
  justify-content: space-between;
}
.fade-in {
  animation: fadeIn 0.3s ease-in-out;
}
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(5px); }
  to { opacity: 1; transform: translateY(0); }
}

/* Toast */
.toast {
  position: fixed;
  top: 20px;
  left: 50%;
  transform: translateX(-50%);
  background: rgba(0,0,0,0.8);
  color: white;
  padding: 10px 20px;
  border-radius: 4px;
  font-size: 14px;
  z-index: 1000;
}

/* 完整提示词弹窗样式 */
.full-prompt-container {
  max-height: 70vh;
  overflow-y: auto;
  border-radius: 4px;
}

.full-prompt-content {
  margin: 0;
  padding: 20px;
  font-family: "Menlo", "Monaco", "Consolas", monospace;
  font-size: 13px;
  line-height: 1.6;
  color: #2c3e50;
  background-color: rgb(249, 249, 249);
  border-radius: 4px;
  white-space: pre-wrap;
  word-wrap: break-word;
  overflow-x: auto;
}

/* 数据库备注样式 */
.db-remarks {
  margin-top: 12px;
  padding: 12px 16px;
  background-color: #fff9e6;
  border-left: 4px solid #ffc107;
  border-radius: 4px;
  font-size: 13px;
  line-height: 1.6;
  color: #856404;
  display: flex;
  align-items: flex-start;
  gap: 8px;
}

.remarks-icon {
  flex-shrink: 0;
  font-size: 16px;
}

.remarks-text {
  flex: 1;
}

/* 数据库信息框 */
.db-info-box {
  margin-top: 16px;
  padding: 12px 16px;
  background-color: #f8f9fa;
  border: 1px solid #e1e4e8;
  border-radius: 6px;
  font-size: 13px;
}

.info-title {
  font-weight: 600;
  color: #2c3e50;
  margin-bottom: 10px;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 6px;
}

.info-item {
  padding: 6px 0;
  display: flex;
  align-items: flex-start;
  border-bottom: 1px dashed #e1e4e8;
}

.info-item:last-child {
  border-bottom: none;
}

.info-label {
  min-width: 100px;
  font-weight: 500;
  color: #666;
}

.info-value {
  flex: 1;
  color: #2c3e50;
  word-break: break-word;
}

.info-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.info-tag {
  display: inline-block;
  padding: 4px 10px;
  background-color: #e3f2fd;
  color: #1976d2;
  border-radius: 4px;
  font-size: 12px;
  line-height: 1.5;
}

.tag {
  display: inline-block;
  padding: 6px 12px;
  background-color: #e8f5e9;
  color: #2e7d32;
  border-radius: 6px;
  font-size: 12px;
  line-height: 1.4;
  font-weight: 500;
  border: 1px solid #c8e6c9;
  transition: all 0.2s ease;
}

.tag:hover {
  background-color: #c8e6c9;
  transform: translateY(-1px);
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.pool-tag {
  background-color: #f3e5f5;
  color: #7b1fa2;
}

/* 复选框组样式 */
.checkbox-group {
  display: flex;
  flex-direction: column;
  gap: 10px;
  margin-top: 16px;
  padding: 12px 16px;
  background-color: #f5f7fa;
  border-radius: 6px;
  border: 1px solid #e8ecf1;
}

.checkbox-label {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #2c3e50;
  cursor: pointer;
  user-select: none;
}

.checkbox-label input[type="checkbox"] {
  cursor: pointer;
  width: 16px;
  height: 16px;
  accent-color: #1976d2;
}

.checkbox-label:hover {
  color: #1976d2;
}

/* 单选标签样式 */
.radio-tag {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 8px 12px;
  background-color: #f0f2f5;
  border: 1px solid #d9d9d9;
  border-radius: 4px;
  font-size: 13px;
  color: #2c3e50;
  cursor: pointer;
  transition: all 0.2s ease;
  user-select: none;
}

.radio-tag:hover {
  border-color: #40a9ff;
  background-color: #e6f7ff;
}

.radio-tag input[type="radio"] {
  cursor: pointer;
  accent-color: #1976d2;
  margin: 0;
}

.radio-tag input[type="radio"]:checked + label,
.radio-tag input:checked {
  background-color: #e6f7ff;
  border-color: #1976d2;
  color: #1976d2;
  font-weight: 500;
}

/* 已选中状态 */
.info-checked {
  background-color: #e3f2fd;
  border-color: #1976d2;
  box-shadow: 0 0 0 2px rgba(25, 118, 210, 0.1);
}

.info-title-wrapper {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.checked-badge {
  display: inline-block;
  padding: 2px 8px;
  background-color: #4caf50;
  color: white;
  border-radius: 12px;
  font-size: 11px;
  font-weight: 600;
  white-space: nowrap;
}
</style>
