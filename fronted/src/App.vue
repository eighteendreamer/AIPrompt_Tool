<template>
  <n-config-provider :theme="theme">
    <n-message-provider>
      <n-dialog-provider>
        <div class="app-shell" :class="{ 'dark-theme': settingsStore.theme === 'dark' }">
          <div class="app-content">
            <router-view />
          </div>
          <!-- 弹窗管理 - 仅在非登录页面显示 -->
          <settings-modal v-if="!isAuthPage" :show="showSettings" @update:show="showSettings = $event" />
          <history-modal v-if="!isAuthPage" ref="historyModalRef" :show="showHistory" @update:show="showHistory = $event" />
          <!-- 固定左下角的用户入口 - 仅在非登录页面显示 -->
          <div v-if="!isAuthPage" class="user-fab">
            <div class="panel-body no-padding">
              <n-dropdown :options="menuOptions" trigger="click" placement="top-start" @select="onSelect">
                <div class="nav-item user-profile">
                  <n-avatar size="large" round :src="avatarUrl" />
                  <div class="user-info">
                    <div class="user-name">{{ userName }}</div>
                    <div class="user-status">{{ authStore.isLoggedIn ? '已登录' : '未登录' }}</div>
                  </div>
                </div>
              </n-dropdown>
            </div>
          </div>
        </div>
      </n-dialog-provider>
    </n-message-provider>
  </n-config-provider>
</template>

<script setup lang="ts">
import { computed, ref, provide, onMounted, onUnmounted } from 'vue'
import { darkTheme, NConfigProvider, NMessageProvider, NDialogProvider, NDropdown, NAvatar } from 'naive-ui'
import { useRouter, useRoute } from 'vue-router'
import { useSettingsStore } from './store/settings'
import { useAuthStore } from './store/auth'
import SettingsModal from './views/Settings.vue'
import HistoryModal from './views/History.vue'
import { SERVER_BASE_URL } from '@/config'

const settingsStore = useSettingsStore()
const authStore = useAuthStore()
const router = useRouter()
const route = useRoute()

// 用于存储登录弹窗的打开事件
const showLoginModalCallback = ref<(() => void) | null>(null)

// 提供给子组件
const openLoginModal = () => {
  showLoginModalCallback.value?.()
}
provide('openLoginModal', openLoginModal)
provide('setLoginModalCallback', (callback: () => void) => {
  showLoginModalCallback.value = callback
})

let handleLoginRequired: (() => void) | null = null

onMounted(() => {
  // 初始化auth store
  authStore.init()

  // 监听全局登录要求事件（当token失效时触发）
  handleLoginRequired = () => {
    console.log('收到登录要求事件，打开登录弹窗')
    // 同时更新 auth store 的登录状态
    authStore.isLoggedIn = false
    authStore.userInfo = null
    // 打开登录弹窗
    openLoginModal()
  }

  window.addEventListener('auth:login-required', handleLoginRequired)
})

// 组件卸载时移除事件监听
onUnmounted(() => {
  if (handleLoginRequired) {
    window.removeEventListener('auth:login-required', handleLoginRequired)
  }
})

const theme = computed(() => {
  return settingsStore.theme === 'dark' ? darkTheme : null
})

const userName = computed(() => authStore.userInfo?.nickname || authStore.userInfo?.username || '游客')
const avatarText = computed(() => userName.value.slice(0, 1).toUpperCase())

// 头像 URL - 与 Settings.vue 保持一致
const avatarUrl = computed(() => {
  const userAvatar = authStore.userInfo?.avatar
  // 如果用户上传过头像，优先使用；否则使用生成的头像
  if (userAvatar) {
    // 如果是相对路径（以/upload开头），需要添加完整的服务器地址
    if (userAvatar.startsWith('/upload/')) {
      return SERVER_BASE_URL + userAvatar
    }
    return userAvatar
  }
  // 没有头像则使用生成的头像
  return `https://ui-avatars.com/api/?name=${authStore.userInfo?.username || 'User'}&background=667eea&color=fff`
})

// 判断是否是登录/注册页面
const isAuthPage = computed(() => {
  return route.path === '/login' || route.path === '/register'
})

// 显示设置弹窗
const showSettings = ref(false)
// 显示历史弹窗
const showHistory = ref(false)
// 历史弹窗的 ref
const historyModalRef = ref()

// 提供给子组件使用
provide('historyModalRef', historyModalRef)

const menuOptions = computed(() => {
  // 根据登录状态动态生成菜单
  const baseMenu = [
    { label: '历史提示詞', key: 'history' },
    { label: '系统设置', key: 'settings' },
    { label: '关于我们', key: 'about' }
  ]
  
  if (authStore.isLoggedIn) {
    // 已登录：添加登出选项
    baseMenu.push({ label: '退出登录', key: 'logout' })
  } else {
    // 未登录：添加登录选项
    baseMenu.push({ label: '登录', key: 'login' })
  }
  
  return baseMenu
})

function onSelect(key: string) {
  if (key === 'history') {
    showHistory.value = true
  } else if (key === 'settings') {
    showSettings.value = true
  } else if (key === 'about') {
    alert('🚀 AI 提示词生成工具\n\n版本: 1.0.0\n作者: 程序员Eighteen\n联系: 3273495516@qq.com & eighteenthstuai@gmail.com\n\n一个基于AI的项目提示词自动生成工具，帮助开发者快速创建项目架构和技术文档。')
  } else if (key === 'login') {
    // 点击登录，打开登录弹窗
    openLoginModal()
  } else if (key === 'logout') {
    // 点击登出，调用登出函数
    handleLogout()
  }
}

// 处理登出
async function handleLogout() {
  try {
    await authStore.logout()
  } catch (error: any) {
    console.error('登出失败:', error)
  }
}
</script>

<style lang="scss">
@import './styles/global.scss';
.app-shell {
  display: flex;
  flex-direction: column;
  height: 100vh;
  background-color: var(--bg-color);
  transition: background-color 0.3s;
}
.app-content { flex: 1; min-height: 0; }
.user-fab {
  position: fixed;
  left: 0;
  bottom: 16px;
  z-index: 1000;
  width: 300px;
  background: var(--card-bg);
  border-right: 1px solid var(--border-color);
  border-top: 1px solid var(--border-color);
  display: flex;
  flex-direction: column;
  max-height: 300px;
  transition: background-color 0.3s, border-color 0.3s;
}

/* 面板头部 - 与 Generator.vue 风格一致 */
.panel-header {
  height: 60px;
  padding: 0 20px;
  border-bottom: 1px solid var(--border-color);
  display: flex;
  align-items: center;
  font-weight: 600;
  font-size: 16px;
  color: #e74c3c;
  background: var(--card-bg);
  flex-shrink: 0;
  transition: background-color 0.3s, border-color 0.3s;
}

/* 面板内容体 */
.panel-body {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
}
.panel-body.no-padding {
  padding: 0;
}

/* 导航项 - 与 Generator.vue 风格一致 */
.nav-item {
  padding: 12px 20px;
  cursor: pointer;
  transition: all 0.2s;
  border-left: 4px solid transparent;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 8px;
  color: var(--text-color);
}

.nav-item:hover {
  background-color: var(--hover-bg);
  color: #e74c3c;
  border-left-color: #e74c3c;
}

.nav-item.active {
  background-color: var(--active-bg);
  border-left-color: #e74c3c;
  color: #e74c3c;
  font-weight: 500;
}

.user-name { font-size: 14px; }

.user-profile {
  display: flex !important;
  align-items: center !important;
  gap: 12px !important;
  padding: 16px 20px !important;
}

.user-info {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.user-info .user-name {
  font-size: 14px;
  font-weight: 500;
  color: var(--text-color);
}

.user-status {
  font-size: 12px;
  color: var(--text-secondary);
}

/* 下拉菜单样式 - 与左侧导航栏风格一致 */
:deep(.n-dropdown) {
  width: 300px !important;
}

:deep(.n-dropdown-menu) {
  width: 300px !important;
  background: var(--card-bg) !important;
  border: 1px solid var(--border-color) !important;
  border-radius: 0 !important;
  box-shadow: 0 2px 8px var(--shadow-color) !important;
  padding: 0 !important;
}

:deep(.n-dropdown-option) {
  padding: 12px 20px !important;
  cursor: pointer !important;
  transition: all 0.2s !important;
  font-size: 14px !important;
  color: var(--text-color) !important;
  height: auto !important;
  line-height: 1.5 !important;
  border-left: 4px solid transparent !important;
}

:deep(.n-dropdown-option:hover) {
  background-color: var(--hover-bg) !important;
  color: #e74c3c !important;
  border-left-color: #e74c3c !important;
}

:deep(.n-dropdown-option.n-dropdown-option--active) {
  background-color: var(--active-bg) !important;
  color: #e74c3c !important;
  border-left-color: #e74c3c !important;
}

:deep(.n-dropdown-option-body) {
  padding: 0 !important;
}

:deep(.n-dropdown-option-body__label) {
  padding: 0 !important;
}
</style>
