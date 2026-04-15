/**
 * 本地存储工具
 */
export const storage = {
  /**
   * 获取存储值
   */
  get<T = any>(key: string): T | null {
    const value = localStorage.getItem(key)
    if (!value) return null
    try {
      return JSON.parse(value)
    } catch {
      return value as unknown as T
    }
  },

  /**
   * 设置存储值
   */
  set(key: string, value: any): void {
    const data = typeof value === 'string' ? value : JSON.stringify(value)
    localStorage.setItem(key, data)
  },

  /**
   * 删除存储值
   */
  remove(key: string): void {
    localStorage.removeItem(key)
  },

  /**
   * 清空所有存储
   */
  clear(): void {
    localStorage.clear()
  }
}

/**
 * Token 管理
 */
export const token = {
  get(): string | null {
    return localStorage.getItem('token')
  },

  set(value: string): void {
    localStorage.setItem('token', value)
  },

  remove(): void {
    localStorage.removeItem('token')
  }
}
