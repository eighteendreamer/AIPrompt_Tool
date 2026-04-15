import request from '@/utils/request'

export interface GenerationHistoryResponse {
  id: number
  projectName: string
  projectDescription: string
  promptContent: string
  ddlContent: string
  apiDocContent: string
  generationStatus: string
  createTime: string
}

export interface PageResult<T> {
  records: T[]
  total: number
  current: number
  size: number
  pages: number
}

/**
 * 获取用户生成历史列表
 */
export function getUserHistory(pageNo: number, pageSize: number) {
  return request.get<any, PageResult<GenerationHistoryResponse>>('/history/list', {
    params: { pageNo, pageSize }
  })
}

/**
 * 搜索用户生成历史
 */
export function searchHistory(projectName: string, pageNo: number, pageSize: number) {
  return request.get<any, PageResult<GenerationHistoryResponse>>('/history/search', {
    params: { projectName, pageNo, pageSize }
  })
}

/**
 * 获取历史记录详情
 */
export function getHistoryDetail(historyId: number) {
  return request.get<any, GenerationHistoryResponse>(`/history/${historyId}`)
}

/**
 * 删除历史记录
 */
export function deleteHistory(historyId: number) {
  return request.delete<any, void>(`/history/${historyId}`)
}
