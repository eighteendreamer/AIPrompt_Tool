import request from '@/utils/request'

export interface UserSettings {
  id: number
  userId: number
  theme: string
  language: string
}

/**
 * 获取用户设置
 */
export function getUserSettings() {
  return request.get<any, UserSettings>('/settings')
}

/**
 * 更新主题
 */
export function updateTheme(theme: string) {
  return request.put<any, void>('/settings/theme', { theme })
}

/**
 * 更新语言
 */
export function updateLanguage(language: string) {
  return request.put<any, void>('/settings/language', { language })
}
