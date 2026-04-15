import { defineStore } from 'pinia'
import { ref } from 'vue'
import { login as loginApi, logout as logoutApi } from '@/api/auth'
import { uploadAvatar as uploadAvatarApi } from '@/api/user'
import { token } from '@/utils/storage'
import type { LoginRequest, LoginResponse } from '@/api/auth'

export const useAuthStore = defineStore('auth', () => {
  const userInfo = ref<LoginResponse | null>(null)
  const isLoggedIn = ref(false)

  // 初始化
  function init() {
    const savedToken = token.get()
    if (savedToken) {
      isLoggedIn.value = true

      // 从localStorage恢复用户信息
      const savedUserInfo = localStorage.getItem('userInfo')
      if (savedUserInfo) {
        try {
          userInfo.value = JSON.parse(savedUserInfo)
        } catch (error) {
          console.error('恢复用户信息失败:', error)
        }
      }
    }
  }

  // 登录
  async function login(data: LoginRequest) {
    try {
      const response = await loginApi(data)
      userInfo.value = response
      token.set(response.token)

      // 保存用户信息到localStorage
      localStorage.setItem('userInfo', JSON.stringify(response))

      isLoggedIn.value = true
      return response
    } catch (error) {
      throw error
    }
  }

  // 登出
  async function logout() {
    try {
      await logoutApi()
    } finally {
      userInfo.value = null
      token.remove()

      // 清除用户信息
      localStorage.removeItem('userInfo')

      isLoggedIn.value = false
    }
  }

  // 更新头像
  async function updateAvatar(avatarUrl: string) {
    try {
      // 更新本地用户信息
      if (userInfo.value) {
        userInfo.value.avatar = avatarUrl
        // 同步更新localStorage
        localStorage.setItem('userInfo', JSON.stringify(userInfo.value))
      }
    } catch (error) {
      throw error
    }
  }

  // 上传头像文件
  async function uploadAvatar(file: File) {
    try {
      const result = await uploadAvatarApi(file)
      // 更新本地用户信息
      if (userInfo.value) {
        userInfo.value.avatar = result.avatar
        // 同步更新localStorage
        localStorage.setItem('userInfo', JSON.stringify(userInfo.value))
      }
      return result
    } catch (error) {
      throw error
    }
  }

  return {
    userInfo,
    isLoggedIn,
    init,
    login,
    logout,
    updateAvatar,
    uploadAvatar
  }
})
