<template>
  <n-modal
    v-model:show="showModal"
    :show-icon="false"
    preset="card"
    :closable="true"
    :mask-closable="false"
    class="login-modal"
    style="width: 550px; max-width: 70vw;"
  >
    <!-- 顶部标题 -->
    <div class="modal-title">
      <div class="title-icon">🚀</div>
      <div class="title-text">
        <h2>欢迎回来</h2>
        <p>登录以享受完整功能</p>
      </div>
    </div>

    <!-- 标签页头 -->
    <div class="login-tabs">
      <div :class="['tab-item', { active: isLoginMode }]" @click="isLoginMode = true">
        <span class="tab-icon">📱</span>
        <span>验证码登录</span>
      </div>
      <div :class="['tab-item', { active: !isLoginMode }]" @click="isLoginMode = false">
        <span class="tab-icon">🔑</span>
        <span>密码登录</span>
      </div>
    </div>


    <!-- 登录表单 -->
    <n-form v-if="isLoginMode" ref="loginFormRef" :model="loginFormData" :rules="loginRules" class="form-content">
      <n-form-item path="phone" label="" class="form-item-custom">
        <n-input-group>
          <n-select v-model:value="phoneCountry" :options="countryOptions" style="width: 100px;" />
          <n-input 
            v-model:value="loginFormData.phone" 
            placeholder="请输入手机号"
            :allow-input="(value) => !value || /^\d+$/.test(value)"
          >
            <template #prefix>
              <span style="font-size: 18px;">📱</span>
            </template>
          </n-input>
        </n-input-group>
      </n-form-item>

      <n-form-item path="code" label="" class="form-item-custom">
        <n-input-group>
          <n-input 
            v-model:value="loginFormData.code" 
            placeholder="请输入验证码"
            :allow-input="(value) => !value || /^\d+$/.test(value)"
            @keyup.enter="handleLoginByCode"
          >
            <template #prefix>
              <span style="font-size: 18px;">🔒</span>
            </template>
          </n-input>
          <n-button 
            secondary 
            :disabled="codeLoading || countdown > 0" 
            class="code-btn"
            @click="sendCode"
          >
            {{ countdownText }}
          </n-button>
        </n-input-group>
      </n-form-item>

      <n-button type="primary" block size="large" class="login-btn" :loading="loading" @click="handleLoginByCode">
        立即登录
      </n-button>
    </n-form>


    <!-- 密码登录表单 -->
    <n-form v-else ref="passwordFormRef" :model="passwordFormData" :rules="passwordRules" class="form-content">
      <n-form-item path="username" label="" class="form-item-custom">
        <div class="input-wrapper">
          <span class="input-icon">👤</span>
          <n-input v-model:value="passwordFormData.username" placeholder="用户名/邮箱" clearable size="large" />
        </div>
      </n-form-item>

      <n-form-item path="password" label="" class="form-item-custom">
        <div class="input-wrapper">
          <span class="input-icon">🔑</span>
          <n-input
            v-model:value="passwordFormData.password"
            type="password"
            placeholder="密码"
            show-password-on="click"
            clearable
            size="large"
            @keyup.enter="handleLoginByPassword"
          />
        </div>
      </n-form-item>

      <n-button type="primary" block size="large" class="login-btn" :loading="loading" @click="handleLoginByPassword">
        立即登录
      </n-button>
    </n-form>

    <!-- 底部说明 -->
    <div class="form-footer">
      <div class="footer-text">
        注册登录即代表阅读并同意我们的
        <a href="#" class="footer-link">用户协议</a>
        、
        <a href="#" class="footer-link">隐私政策</a>
        。未注册的手机号将自动注册
      </div>
    </div>
  </n-modal>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { useMessage, NModal, NForm, NFormItem, NInput, NInputGroup, NButton, NSelect } from 'naive-ui'
import { useAuthStore } from '@/store/auth'

const message = useMessage()
const authStore = useAuthStore()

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

// 标签页状态
const isLoginMode = ref(true)

// 验证码登录表单
const loginFormRef = ref()
const loginFormData = ref({
  phone: '',
  code: ''
})

const loginRules = {
  phone: { required: true, message: '请输入手机号', trigger: 'blur' },
  code: { required: true, message: '请输入验证码', trigger: 'blur' }
}

// 密码登录表单
const passwordFormRef = ref()
const passwordFormData = ref({
  username: '',
  password: ''
})

const passwordRules = {
  username: { required: true, message: '请输入用户名或邮箱', trigger: 'blur' },
  password: { required: true, message: '请输入密码', trigger: 'blur' }
}

// 国家代码
const phoneCountry = ref('+86')
const countryOptions = [
  { label: '+86', value: '+86' },
  { label: '+1', value: '+1' },
  { label: '+44', value: '+44' }
]

// 加载状态
const loading = ref(false)
const codeLoading = ref(false)
const countdown = ref(0)

const countdownText = computed(() => {
  return countdown.value > 0 ? `${countdown.value}s` : '发送验证码'
})

// 验证码计时器
watch(countdown, (val) => {
  if (val > 0) {
    setTimeout(() => {
      countdown.value--
    }, 1000)
  }
})

// 验证码登录
async function handleLoginByCode() {
  try {
    await loginFormRef.value?.validate()
    loading.value = true

    // 模拟验证码登录（实际需要调用后端接口）
    console.log('验证码登录:', {
      phone: phoneCountry.value + loginFormData.value.phone,
      code: loginFormData.value.code
    })

    message.success('登录成功')
    showModal.value = false

    // 这里应该调用后端验证码登录接口
    // 示例使用用户名密码登录 (演示)
    await authStore.login({
      username: 'demo',
      password: 'demo123'
    })
  } catch (error: any) {
    message.error(error.message || '登录失败')
  } finally {
    loading.value = false
  }
}

// 密码登录
async function handleLoginByPassword() {
  try {
    await passwordFormRef.value?.validate()
    loading.value = true

    await authStore.login({
      username: passwordFormData.value.username,
      password: passwordFormData.value.password
    })

    message.success('登录成功')
    showModal.value = false
  } catch (error: any) {
    message.error(error.message || '登录失败')
  } finally {
    loading.value = false
  }
}


// 发送验证码
function sendCode() {
  // 验证手机号
  if (!loginFormData.value.phone) {
    message.warning('请先输入手机号')
    return
  }
  
  if (loginFormData.value.phone.length < 6) {
    message.warning('请输入有效的手机号')
    return
  }
  
  codeLoading.value = true
  
  // 模拟发送验证码
  setTimeout(() => {
    countdown.value = 60
    message.success('验证码已发送到 ' + phoneCountry.value + ' ' + loginFormData.value.phone)
    codeLoading.value = false
  }, 500)
}
</script>

<style scoped lang="scss">
// 模态框整体样式
:deep(.login-modal) {
  .n-card {
    border-radius: 1px;
    box-shadow: 0 20px 60px rgba(102, 126, 234, 0.25), 0 0 0 1px rgba(102, 126, 234, 0.05);
    overflow: hidden;
    background: linear-gradient(135deg, #ffffff 0%, #f8f9ff 100%);

    @media (max-width: 600px) {
      border-radius: 16px;
    }
  }

  .n-card__content {
    padding: 40px 45px;
    max-height: 700px;
    overflow-y: auto;
    
    /* 自定义滚动条样式 */
    &::-webkit-scrollbar {
      width: 6px;
    }
    
    &::-webkit-scrollbar-track {
      background: rgba(102, 126, 234, 0.05);
      border-radius: 3px;
    }
    
    &::-webkit-scrollbar-thumb {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border-radius: 3px;
      
      &:hover {
        background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
      }
    }

    @media (max-width: 600px) {
      padding: 30px 24px;
      max-height: 80vh;
    }
  }
  
  .n-card-header {
    display: none;
  }
}

// 顶部标题
.modal-title {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 30px;
  padding-bottom: 20px;
  border-bottom: 2px solid rgba(102, 126, 234, 0.1);

  .title-icon {
    font-size: 48px;
    animation: float 3s ease-in-out infinite;
    flex-shrink: 0;
    filter: drop-shadow(0 4px 8px rgba(102, 126, 234, 0.3));
  }

  .title-text {
    flex: 1;
    min-width: 0;

    h2 {
      margin: 0;
      font-size: 28px;
      font-weight: 800;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
      word-break: break-word;
      letter-spacing: -0.5px;
    }

    p {
      margin: 6px 0 0 0;
      font-size: 14px;
      color: #8b96a5;
      font-weight: 500;
    }
  }

  @media (max-width: 600px) {
    gap: 12px;
    margin-bottom: 24px;
    padding-bottom: 16px;

    .title-icon {
      font-size: 36px;
    }

    .title-text {
      h2 {
        font-size: 22px;
      }

      p {
        font-size: 13px;
      }
    }
  }
}

@keyframes float {
  0%, 100% { 
    transform: translateY(0px) rotate(0deg); 
  }
  50% { 
    transform: translateY(-12px) rotate(5deg); 
  }
}

// 标签页样式
.login-tabs {
  display: flex;
  gap: 10px;
  margin-bottom: 30px;
  background: rgba(102, 126, 234, 0.06);
  padding: 6px;
  border-radius: 14px;
  box-shadow: inset 0 2px 4px rgba(102, 126, 234, 0.1);

  .tab-item {
    flex: 1;
    padding: 14px 20px;
    cursor: pointer;
    color: #6b7280;
    font-size: 15px;
    font-weight: 700;
    border-radius: 10px;
    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    text-align: center;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    white-space: nowrap;
    position: relative;

    .tab-icon {
      font-size: 20px;
      flex-shrink: 0;
      transition: transform 0.3s ease;
    }

    &.active {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: #fff;
      box-shadow: 0 6px 20px rgba(102, 126, 234, 0.45), 
                  0 0 0 1px rgba(255, 255, 255, 0.1) inset;
      
      .tab-icon {
        transform: scale(1.1);
      }
    }

    &:hover:not(.active) {
      background: rgba(255, 255, 255, 0.9);
      color: #667eea;
      box-shadow: 0 2px 8px rgba(102, 126, 234, 0.15);
      
      .tab-icon {
        transform: translateY(-2px);
      }
    }
  }

  @media (max-width: 600px) {
    gap: 8px;
    margin-bottom: 24px;

    .tab-item {
      padding: 12px 16px;
      font-size: 14px;

      .tab-icon {
        font-size: 18px;
      }
    }
  }
}

// 表单项自定义样式
.form-item-custom {
  margin-bottom: 20px;

  .input-wrapper {
    position: relative;

    .input-icon {
      position: absolute;
      left: 16px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 20px;
      z-index: 10;
      pointer-events: none;
      opacity: 0.7;
    }

    :deep(.n-input-group) {
      display: flex;
      width: 100%;
      overflow: hidden;

      .n-input {
        flex: 1;
      }
      
      .n-input__input-el {
        padding-left: 50px !important;
      }
    }
    
    :deep(.n-input:not(.n-input-group .n-input)) {
      .n-input-wrapper {
        padding-left: 0 !important;
      }
      
      .n-input__input-el {
        padding-left: 50px !important;
      }
    }

    :deep(.n-input__input-el) {
      padding-left: 50px !important;
      font-size: 15px;
      font-weight: 500;
    }
    
    :deep(.n-input__placeholder) {
      padding-left: 50px !important;
    }
  }

  @media (max-width: 600px) {
    margin-bottom: 16px;

    .input-wrapper {
      

      :deep(.n-input-group) {
        .n-input__input-el {
          padding-left: 44px !important;
        }
      }
      
      :deep(.n-input:not(.n-input-group .n-input)) {
        .n-input__input-el {
          padding-left: 44px !important;
        }
      }

      :deep(.n-input__input-el) {
        padding-left: 44px !important;
        font-size: 14px;
      }
      
      :deep(.n-input__placeholder) {
        padding-left: 44px !important;
      }
    }
  }
}

// 输入框样式优化
:deep(.n-input) {
  border-radius: 14px;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: 2px solid rgba(102, 126, 234, 0.1);
  background: rgba(255, 255, 255, 0.8);

  &:hover {
    border-color: rgba(102, 126, 234, 0.3);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.12);
    background: #ffffff;
  }

  &.n-input--focus {
    border-color: #667eea;
    box-shadow: 0 6px 20px rgba(102, 126, 234, 0.25), 
                0 0 0 3px rgba(102, 126, 234, 0.1);
    background: #ffffff;
  }
}

// Input Group 统一样式
:deep(.n-input-group) {
  display: flex;
  align-items: stretch;
  
  // 第一个元素（select 或 input）左圆角
  > :first-child {
    border-radius: 14px 0 0 14px !important;
    
    .n-base-selection,
    .n-input__input-el,
    .n-input-wrapper {
      border-radius: 14px 0 0 14px !important;
    }
  }
  
  // 最后一个元素（input 或 button）右圆角
  > :last-child {
    border-radius: 0 14px 14px 0 !important;
    
    .n-base-selection,
    .n-input__input-el,
    .n-input-wrapper {
      border-radius: 0 14px 14px 0 !important;
    }
  }
  
  // 如果只有一个元素，保持完整圆角
  > :only-child {
    border-radius: 14px !important;
    
    .n-base-selection,
    .n-input__input-el,
    .n-input-wrapper {
      border-radius: 14px !important;
    }
  }

  // Select 选择器样式
  .n-select {
    .n-base-selection {
      height: 40px !important;
      border: 2px solid rgba(102, 126, 234, 0.1);
      background: rgba(255, 255, 255, 0.8);
      transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
      
      &:hover {
        border-color: rgba(102, 126, 234, 0.3);
        background: #ffffff;
      }
      
      .n-base-selection__border,
      .n-base-selection__state-border {
        border: none !important;
      }
    }
  }
  
  // Input 输入框样式
  .n-input {
    flex: 1;
    
    .n-input-wrapper {
      height: 40px !important;
      padding: 0 !important;
    }
    
    .n-input__input-el {
      height: 40px !important;
      line-height: 40px !important;
    }
  }

  // 验证码按钮样式
  .code-btn {
    height: 40px !important;
    min-width: 130px;
    flex-shrink: 0;
    font-weight: 600;
    font-size: 14px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    transition: all 0.3s ease;
    padding: 0 20px;
    
    &:hover:not(:disabled) {
      transform: translateX(-2px);
      box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
    }
    
    &:disabled {
      opacity: 0.7;
      cursor: not-allowed;
      background: linear-gradient(135deg, #9ca3af 0%, #6b7280 100%);
    }
  }

  @media (max-width: 600px) {
    .code-btn {
      min-width: 100px;
      font-size: 13px;
      padding: 0 12px;
    }
  }
}

// 登录按钮
.login-btn {
  margin-top: 28px;
  height: 50px;
  border-radius: 14px;
  font-size: 16px;
  font-weight: 700;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border: none;
  box-shadow: 0 8px 24px rgba(102, 126, 234, 0.4),
              0 0 0 1px rgba(255, 255, 255, 0.1) inset;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  width: 100%;
  letter-spacing: 0.5px;
  position: relative;
  overflow: hidden;
  
  &::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
    transition: left 0.5s;
  }

  &:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 32px rgba(102, 126, 234, 0.5),
                0 0 0 1px rgba(255, 255, 255, 0.2) inset;
    
    &::before {
      left: 100%;
    }
  }

  &:active {
    transform: translateY(-1px);
  }

  @media (max-width: 600px) {
    margin-top: 24px;
    height: 46px;
    font-size: 15px;
  }
}

// 底部样式
.form-footer {
  margin-top: 32px;
  padding-top: 24px;
  border-top: 2px solid rgba(102, 126, 234, 0.1);

  .footer-text {
    font-size: 13px;
    color: #8b96a5;
    line-height: 1.7;
    text-align: center;
    word-break: break-word;
    font-weight: 500;

    .footer-link {
      color: #667eea;
      text-decoration: none;
      font-weight: 700;
      transition: all 0.3s ease;
      position: relative;

      &::after {
        content: '';
        position: absolute;
        bottom: -2px;
        left: 0;
        width: 0;
        height: 2px;
        background: linear-gradient(90deg, #667eea, #764ba2);
        transition: width 0.3s ease;
      }

      &:hover {
        color: #764ba2;
        
        &::after {
          width: 100%;
        }
      }
    }
  }

  @media (max-width: 600px) {
    margin-top: 24px;
    padding-top: 20px;

    .footer-text {
      font-size: 12px;
      line-height: 1.6;
    }
  }

  .login-methods {
    display: flex;
    justify-content: center;
    gap: 16px;
    margin-top: 20px;

    .login-method {
      width: 52px;
      height: 52px;
      border-radius: 14px;
      background: linear-gradient(135deg, #f5f7fa 0%, #e8eeff 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
      flex-shrink: 0;
      border: 2px solid rgba(102, 126, 234, 0.1);

      span {
        font-size: 26px;
        transition: transform 0.3s ease;
      }

      &:hover {
        transform: translateY(-6px) scale(1.08);
        box-shadow: 0 12px 24px rgba(102, 126, 234, 0.3);
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-color: transparent;
        
        span {
          transform: rotate(10deg) scale(1.1);
        }
      }
    }

    @media (max-width: 600px) {
      gap: 12px;
      margin-top: 16px;

      .login-method {
        width: 46px;
        height: 46px;

        span {
          font-size: 22px;
        }
      }
    }
  }
}

// 表单验证样式优化
:deep(.n-form-item) {
  .n-form-item-label {
    display: none;
  }
  
  .n-form-item-feedback-wrapper {
    min-height: 0;
    padding-top: 6px;
  }
  
  .n-form-item-feedback {
    font-size: 12px;
    color: #f56c6c;
    font-weight: 500;
    padding-left: 4px;
  }
}

// N-input prefix 样式
:deep(.n-input__prefix) {
  margin-right: 8px;
}

// 表单内容间距
.form-content {
  margin: 0;
  
  .form-item-custom {
    &:last-of-type {
      margin-bottom: 0;
    }
  }
}
</style>
