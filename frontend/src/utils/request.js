import axios from 'axios'
import {ElMessage} from 'element-plus'
import router from '@/router/index.js'

//创建axios实例
const service = axios.create({
  baseURL:'/api',
  timeout:30000,
})

//请求拦截器
service.interceptors.request.use(
  config => { 
    //获取token
    const token = localStorage.getItem('token')
    if(token){
      config.headers['Authorization'] = 'Bearer ' + token
    }
  return config
  },  
  error => {
    return Promise.reject(error)
  }
)

//响应拦截器
service.interceptors.response.use(
  response => {
    const res = response.data
    if(res.code !== 200){
      ElMessage.error(res.msg || '请求失败')
      if(res.code === 401){
        localStorage.removeItem('token')
        localStorage.removeItem('userInfo')
        localStorage.removeItem('menuList')
        router.push('/login')
      }
       return Promise.reject(res)
    }
    return response.data
  },
  error => {
    return Promise.reject(error)
  }
)

export default service