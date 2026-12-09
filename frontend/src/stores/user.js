import { defineStore } from 'pinia'
import { ref } from 'vue'

   
 export const useUserStore = defineStore('user', () => {
       const token = ref(localStorage.getItem('token') || '')
       const userInfo = ref(null)
       const menuList = ref([])
       
       const saveInfo=localStorage.getItem("userInfo")
       if(saveInfo){
        userInfo.value=JSON.parse(saveInfo)
       }
       const saveMenus=localStorage.getItem("menuList")
       if(saveMenus){
        menuList.value=JSON.parse(saveMenus)
       }

       const setLoginInfo=(data)=>{
          token.value = data.token 
          userInfo.value = data.userInfo
          menuList.value = data.menuList
          localStorage.setItem('token', data.token)
          localStorage.setItem('userInfo', JSON.stringify(data.userInfo))
          localStorage.setItem('menuList', JSON.stringify(data.menuList))
       }

       const updateUserInfo=(payload)=>{
        if(userInfo.value){
          Object.assign(userInfo.value, payload)
          localStorage.setItem('userInfo', JSON.stringify(userInfo.value))
        }

       }
       
//判断是否为管理员
         const isAdmin=()=>{
          return userInfo.value?.role?.includes('ADMIN')
         }

//退出登录
         const logout=()=>{
          token.value = ''
          userInfo.value = null
          menuList.value = []
          localStorage.removeItem('token')
          localStorage.removeItem('userInfo')
          localStorage.removeItem('menuList')
         }



          return {
            token,
            userInfo,
            menuList,
            setLoginInfo,
            updateUserInfo,
            isAdmin,
            logout
          }
})