import { createRouter, createWebHistory } from 'vue-router'
import type { RouteRecordRaw } from 'vue-router'
import { token } from '@/utils/storage'

const routes: Array<RouteRecordRaw> = [
  {
    path: '/',
    redirect: '/generator'
  },
  {
    path: '/generator',
    name: 'Generator',
    component: () => import('@/views/Generator.vue'),
    meta: { requiresAuth: false }
  }
]

const router = createRouter({
  history: createWebHistory(process.env.BASE_URL),
  routes
})

// 路由守卫 - 简化：所有路由都可以访问，登录状态由弹窗管理
router.beforeEach((to, _from, next) => {
  const hasToken = !!token.get()

  // 如果已登录用户访问登录/注册页，重定向到主页
  if ((to.path === '/register') && hasToken) {
    next('/generator')
  } else {
    // 其他情况正常跳转
    next()
  }
})

export {}

export default router
