import axios from 'axios'
import type { AxiosInstance, AxiosRequestConfig, AxiosResponse } from 'axios'

const request: AxiosInstance = axios.create({
  baseURL: '/api',
  timeout: 60000
})

// 请求拦截器
request.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token')
    if (token) {
      // Sa-Token 期望直接的 token 值，不需要 Bearer 前缀
      // token-name 配置为 Authorization，所以直接设置 Authorization header
      config.headers.Authorization = token
      console.log('发送请求时的 token:', token.substring(0, 20) + '...')
    }
    return config
  },
  (error) => Promise.reject(error)
)

// 响应拦截器
request.interceptors.response.use(
  (response: AxiosResponse) => {
    const { code, data, message } = response.data
    if (code === 200) {
      return data
    }
    // 处理错误响应
    return Promise.reject(new Error(message || '请求失败'))
  },
  (error) => {
    // 处理响应错误
    if (error.response?.status === 401) {
      // Token 无效，清除本地数据
      console.warn('自动登出：Token 无效或已过期')
      localStorage.removeItem('token')
      localStorage.removeItem('userInfo')
      localStorage.removeItem('ai_prompt_gen_vue_v1')

      // 不再跳转，由页面自行处理未登录状态
    }

    const message = error.response?.data?.message || error.message || '网络错误'
    return Promise.reject(new Error(message))
  }
)

export default request
