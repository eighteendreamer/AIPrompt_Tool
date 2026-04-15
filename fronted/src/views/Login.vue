<template>
  <div class="login-container">
    <n-card class="login-card" title="AI 提示词生成工具">
      <n-form ref="formRef" :model="formData" :rules="rules">
        <n-form-item path="username" label="用户名">
          <n-input v-model:value="formData.username" placeholder="请输入用户名" />
        </n-form-item>
        <n-form-item path="password" label="密码">
          <n-input
            v-model:value="formData.password"
            type="password"
            show-password-on="click"
            placeholder="请输入密码"
            @keyup.enter="handleLogin"
          />
        </n-form-item>
        <n-form-item>
          <n-button type="primary" block :loading="loading" @click="handleLogin">
            登录
          </n-button>
        </n-form-item>
        <n-form-item>
          <n-button text @click="$router.push('/register')">
            还没有账号？立即注册
          </n-button>
        </n-form-item>
      </n-form>
    </n-card>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useMessage, NCard, NForm, NFormItem, NInput, NButton } from 'naive-ui'
import { useAuthStore } from '@/store/auth'
import { token } from '@/utils/storage'

const router = useRouter()
const message = useMessage()
const authStore = useAuthStore()

const formRef = ref()
const loading = ref(false)
const formData = ref({
  username: '',
  password: ''
})

const rules = {
  username: { required: true, message: '请输入用户名', trigger: 'blur' },
  password: { required: true, message: '请输入密码', trigger: 'blur' }
}

onMounted(() => {
  // 如果有旧token，清除它以便用户能正常进入login页面
  const existingToken = token.get()
  if (existingToken) {
    // 需要根据另一个条件决定是否清除
    // 如果得不到有效的用户信息，说明有旧token
    if (!authStore.userInfo || !authStore.isLoggedIn) {
      token.remove()
      console.log('清除了旧的无效token')
    }
  }
})

// ... existing code ...

async function handleLogin() {
  try {
    await formRef.value?.validate()
    loading.value = true
    await authStore.login(formData.value)
    message.success('登录成功')
    router.push('/generator')
  } catch (error: any) {
    // 如果登录失败，清除token
    token.remove()
    message.error(error.message || '登录失败')
  } finally {
    loading.value = false
  }
}
</script>

<style scoped lang="scss">
.login-container {
  width: 100%;
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.login-card {
  width: 100%;
  max-width: 420px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);

  @media (max-width: 480px) {
    max-width: 100%;
  }
}
</style>
