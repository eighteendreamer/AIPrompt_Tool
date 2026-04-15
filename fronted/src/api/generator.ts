import request from '@/utils/request'

export interface TechStack {
  id: number
  name: string
  category: string
  githubRepo: string
  defaultVersion: string
  description: string
  sortOrder: number
}

export interface GenerateRequest {
  projectName: string
  projectDescription: string
  techStackIds: string
  includeDdl?: boolean
  includeApiDoc?: boolean
}

export interface GenerateFullPromptRequest {
  promptContent: string
  includeApiDoc: boolean
  includeDdl: boolean
  projectInfo: any
}

export interface GenerationHistory {
  id: number
  projectName: string
  projectDescription: string
  promptContent: string
  fullPromptContent?: string  // 完整的提示词内容
  ddlContent: string
  apiDocContent: string
  generationStatus: string
  createTime: string
}

/**
 * 生成项目内容
 */
export function generateContent(data: GenerateRequest) {
  return request.post<any, GenerationHistory>('/generator/generate', data)
}

/**
 * 获取所有技术栈
 */
export function getAllTechStacks() {
  return request.get<any, TechStack[]>('/generator/tech-stacks')
}

/**
 * 按分类获取技术栈
 */
export function getTechStacksByCategory(category: string) {
  return request.get<any, TechStack[]>(`/generator/tech-stacks/category/${category}`)
}

/**
 * 生成完整提示词（包括API文档和DDL）
 */
export function generateFullPrompt(data: GenerateFullPromptRequest) {
  return request.post<any, GenerationHistory>('/generator/generate-full', data)
}

/**
 * 获取后端技术栈配置
 */
export function getBackendConfig() {
  return request.get<any, any>('/generator/backend-config')
}

/**
 * 获取前端技术栈配置
 */
export function getFrontendConfig() {
  return request.get<any, any>('/generator/frontend-config')
}

/**
 * 获取数据库配置
 */
export function getDatabaseConfig() {
  return request.get<any, any>('/generator/database-config')
}
