import request from '@/utils/request.js'


export function login(data){
  return request({
    url:'/auth/login',
    method:'post',
    data
  })
}


export function profile(data) {
  return request({
    url:'/auth/profile',
    method:'put',
    data
  })
}

export function changePassword(data) {
  return request({
    url:'/auth/change-password',
    method:'post',
    data
  })
}