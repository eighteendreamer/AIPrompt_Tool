import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
import pinia from './store'
import { useAuthStore } from './store/auth'
import './styles/global.scss'

const app = createApp(App)

app.use(router)
app.use(pinia)

// 初始化认证状态
const authStore = useAuthStore()
authStore.init()

// 全局未捕获的 Promise 拒绝处理
app.config.errorHandler = (err, instance, info) => {
  console.error('Global error:', err, info)
}

// 处理未捕获的 Promise 拒绝
window.addEventListener('unhandledrejection', event => {
  console.error('Unhandled promise rejection:', event.reason)
  // 防止浏览器的默认处理
  event.preventDefault()
})

app.mount('#app')
