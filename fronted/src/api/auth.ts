import request from '@/utils/request'

export interface LoginRequest {
  username: string
  password: string
}

export interface RegisterRequest {
  username: string
  password: string
  email?: string
  nickname?: string
}

export interface LoginResponse {
  token: string
  userId: number
  username: string
  nickname: string
  avatar?: string
}

/**
 * 用户登录
 */
export function login(data: LoginRequest) {
  return request.post<any, LoginResponse>('/auth/login', data)
}

/**
 * 用户注册
 */
export function register(data: RegisterRequest) {
  return request.post<any, void>('/auth/register', data)
}

/**
 * 用户登出
 */
export function logout() {
  return request.post<any, void>('/auth/logout')
}
