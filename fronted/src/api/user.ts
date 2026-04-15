import request from '@/utils/request'

export interface UploadAvatarResponse {
  avatar: string
}

/**
 * 上传用户头像文件
 */
export function uploadAvatar(file: File) {
  const formData = new FormData()
  formData.append('file', file)
  
  return request.post<any, UploadAvatarResponse>('/user/avatar/upload', formData, {
    headers: {
      'Content-Type': 'multipart/form-data'
    }
  })
}
