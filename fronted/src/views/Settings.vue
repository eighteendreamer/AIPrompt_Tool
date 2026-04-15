<template>
  <n-modal
    v-model:show="showModal"
    :show-icon="false"
    preset="card"
    style="width: 500px; max-width: 90vw;"
    :closable="true"
  >
    <template #header>
      <div class="modal-header">
        <span>⚙️ 系统设置</span>
      </div>
    </template>

    <div class="settings-container">
      <!-- 账户信息区域 -->
      <div class="settings-section">
        <div class="section-title">账户管理</div>
        
        <div class="account-card">
          <div class="account-info">
            <div class="avatar-wrapper" @click="triggerUpload">
              <n-avatar :size="48" :src="avatarUrl" />
              <div class="avatar-overlay">
                <span>📷</span>
              </div>
            </div>
            <input 
              ref="fileInput" 
              type="file" 
              accept="image/*" 
              style="display: none" 
              @change="handleAvatarUpload"
            />
            <div class="account-details">
              <div class="account-name">{{ authStore.userInfo?.username || '未知用户' }}</div>
              <div class="account-id">ID: {{ authStore.userInfo?.userId || '-' }}</div>
            </div>
          </div>
        </div>
      </div>

      <!-- 主题设置区域 -->
      <div class="settings-section">
        <div class="section-title">通用</div>
        
        <div class="setting-item">
          <div class="setting-label">
            <span>🌙 界面主题</span>
          </div>
          <div class="setting-control">
            <n-select
              v-model:value="selectedTheme"
              :options="themeOptions"
              style="width: 150px;"
            />
          </div>
        </div>
      </div>

      <!-- 登出区域 -->
      <div class="settings-footer">
        <n-button
          type="error"
          block
          size="large"
          @click="handleLogout"
        >
          退出登录
        </n-button>
      </div>
    </div>
  </n-modal>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import { useMessage, useDialog, NModal, NSelect, NButton, NAvatar } from 'naive-ui'
import { useAuthStore } from '@/store/auth'
import { useSettingsStore } from '@/store/settings'
import { SERVER_BASE_URL } from '@/config'

interface Props {
  show: boolean
}

interface Emits {
  (e: 'update:show', value: boolean): void
}

const props = withDefaults(defineProps<Props>(), {
  show: false
})

const emit = defineEmits<Emits>()

const showModal = computed({
  get: () => props.show,
  set: (value) => emit('update:show', value)
})

const message = useMessage()
const dialog = useDialog()
const router = useRouter()
const authStore = useAuthStore()
const settingsStore = useSettingsStore()

// 主题选项
const themeOptions = [
  { label: '浅色', value: 'light' },
  { label: '深色', value: 'dark' }
]

// 当前选中的主题
const selectedTheme = computed({
  get: () => settingsStore.theme,
  set: (value) => {
    settingsStore.setTheme(value)
  }
})

// 头像 URL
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

// 文件输入引用
const fileInput = ref<HTMLInputElement | null>(null)

// 触发文件选择
const triggerUpload = () => {
  fileInput.value?.click()
}

// 处理头像上传
const handleAvatarUpload = async (event: Event) => {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  
  if (!file) return
  
  // 验证文件大小（最大2MB）
  if (file.size > 2 * 1024 * 1024) {
    message.error('图片大小不能超过2MB')
    return
  }
  
  // 验证文件类型
  if (!file.type.startsWith('image/')) {
    message.error('只能上传图片文件')
    return
  }
  
  try {
    // 调用后端API上传文件
    await authStore.uploadAvatar(file)
    message.success('头像上传成功')
  } catch (error: any) {
    message.error(error.message || '头像上传失败')
  } finally {
    // 清空input，允许重复上传同一个文件
    if (target) {
      target.value = ''
    }
  }
}

// 处理登出
async function handleLogout() {
  dialog.warning({
    title: '确认登出',
    content: '您确定要退出登录吗？',
    positiveText: '确定',
    negativeText: '取消',
    onPositiveClick: async () => {
      try {
        await authStore.logout()
        message.success('登出成功')
        showModal.value = false
      } catch (error: any) {
        message.error(error.message || '登出失败')
      }
    }
  })
}
</script>

<style scoped lang="scss">
.modal-header {
  display: flex;
  align-items: center;
  font-size: 16px;
  font-weight: 600;
}

.settings-container {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.settings-section {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.section-title {
  font-size: 12px;
  font-weight: 600;
  color: var(--text-secondary);
  text-transform: uppercase;
  letter-spacing: 0.5px;
  margin-bottom: 8px;
}

// 账户卡片
.account-card {
  padding: 16px;
  background: var(--input-bg);
  border-radius: 8px;
  transition: all 0.2s;

  .account-info {
    display: flex;
    align-items: center;
    gap: 12px;

    .avatar-wrapper {
      position: relative;
      cursor: pointer;
      border-radius: 50%;
      overflow: hidden;

      &:hover .avatar-overlay {
        opacity: 1;
      }
    }

    .avatar-overlay {
      position: absolute;
      top: 0;
      left: 0;
      width: 48px;
      height: 48px;
      border-radius: 50%;
      background: rgba(0, 0, 0, 0.5);
      display: flex;
      align-items: center;
      justify-content: center;
      opacity: 0;
      transition: opacity 0.2s;

      span {
        font-size: 20px;
      }
    }

    .account-details {
      display: flex;
      flex-direction: column;
      gap: 4px;

      .account-name {
        font-size: 14px;
        font-weight: 600;
        color: var(--text-color);
      }

      .account-id {
        font-size: 12px;
        color: var(--text-secondary);
      }
    }
  }
}

// 设置项
.setting-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid var(--divider-color);

  &:last-child {
    border-bottom: none;
  }

  .setting-label {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 14px;
    color: var(--text-color);
  }

  .setting-control {
    display: flex;
    align-items: center;
  }
}

// 页脚
.settings-footer {
  margin-top: 24px;
  padding-top: 24px;
  border-top: 1px solid var(--border-color);
}

// 深色主题适配
:deep(.n-modal) {
  // 根据主题调整样式
}
</style>
