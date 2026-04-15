import { defineStore } from 'pinia'
import { ref } from 'vue'
import { getUserSettings as getUserSettingsApi } from '@/api/settings'
import type { UserSettings } from '@/api/settings'

export const useSettingsStore = defineStore('settings', () => {
  const settings = ref<UserSettings | null>(null)
  const theme = ref<'light' | 'dark'>('light')

  // 从 localStorage 初始化主题
  const initTheme = () => {
    const savedTheme = localStorage.getItem('theme')
    if (savedTheme === 'light' || savedTheme === 'dark') {
      theme.value = savedTheme
    }
  }

  // 获取用户设置
  async function fetchSettings() {
    try {
      const response = await getUserSettingsApi()
      settings.value = response
      theme.value = response.theme as 'light' | 'dark'
      // 同步到 localStorage
      localStorage.setItem('theme', theme.value)
    } catch (error) {
      console.error('获取用户设置失败:', error)
    }
  }

  // 切换主题
  function toggleTheme() {
    theme.value = theme.value === 'light' ? 'dark' : 'light'
    // 保存到 localStorage
    localStorage.setItem('theme', theme.value)
  }

  // 设置主题
  function setTheme(value: 'light' | 'dark') {
    theme.value = value
    // 保存到 localStorage
    localStorage.setItem('theme', theme.value)
  }

  // 初始化主题
  initTheme()

  return {
    settings,
    theme,
    fetchSettings,
    toggleTheme,
    setTheme
  }
})
