import { pa } from 'element-plus/es/locale/index.mjs'
import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  {
    path: '/admin',
    name: 'AdminLayout',
    meta: {requiresAuth: true},
    component: () => import('@/layouts/MainLayout.vue'),
    children: [
      {
        path: 'dashboard',
        name: 'AdminDashboard',
        component: () => import('@/views/dashboard/DashboardPage.vue'),
        meta: {
          title: '首页'
        }
      },
      {
        path: 'user/list',
        name: 'UserList',
        component: () => import('@/views/user/UserList.vue'),
        meta: {
          title: '用户列表'
        }
      },
      {
        path:'user/profile',
        name:'UserProfile',
        component: () => import('@/views/user/Profile.vue'),
        meta: {
          title: '用户信息'
        }
      },
      {
        path: 'food/category',
        name: 'FoodCategory',
        component: () => import('@/views/food/CategoryList.vue'),
        meta: {
          title: '食物分类'
        }
      },
      {
        path: 'food/list',
        name: 'FoodList',
        component: () => import('@/views/food/FoodList.vue'),
        meta: {
          title: '食物信息'
        }
      },
      {
        path: 'food/recipe',
        name: 'RecipeList',
        component: () => import('@/views/food/RecipeList.vue'),
        meta: {
          title: '食谱管理'
        }
      },
      {
        path: 'recommend/daily',
        name: 'AdminDailyRecommend',
        component: () => import('@/views/recommend/AdminDailyOverview.vue'),
        meta: {
          title: '每日推荐'
        }
      },
      {
        path: 'recommend/record',
        name: 'RecommendRecord',
        component: () => import('@/views/recommend/RecommendRecordList.vue'),
        meta: {
          title: '推荐记录'
        }
      },
      {
        path:'recommend/ai',
        name:'DailyRecommend',
        component: () => import('@/views/recommend/DailyRecommend.vue'),
        meta: {
          title: 'AI推荐'
        }
      },
      {
        path:'diet-plan/list',
        name:'DietPlanList',
        component: () => import('@/views/diet-plan/DietPlanList.vue'),
        meta: {
          title: '饮食计划列表'
        }
      },
      {
        path:'health/list',
        name:'HealthList',
        component: () => import('@/views/health/HealthProfileList.vue'),
        meta: {
          title: '健康记录'
        }
      },
      {
        path:'notice/list',
        name:'NoticeList',
        component: () => import('@/views/notice/NoticeList.vue'),
        meta: {
          title: '通知列表'
        }
      }
    ]
  },
  {
       path:'/home',
       component: () => import('@/layouts/UserLayout.vue'),
       redirect:'/home/index',
       children:[
        {path: 'index',
        name: 'UserHome',
        component: () => import('@/views/home/UserHome.vue'),
        meta: {
          title: '用户首页'
        }
      },
      {
        path:'food',
        name:'UserFood',
        component: () => import('@/views/food/FoodList.vue'),
        meta: {
          title: '用户食物信息'
        }
      },
      {
        path:'recipe',
        name:'UserRecipe',
        component: () => import('@/views/food/RecipeList.vue'),
        meta: {
          title: '用户食谱'
        }
      },
      {
        path:'health',
        name:'UserHealth',
        component: () => import('@/views/health/HealthProfile.vue'),
        meta: {
          title: '用户健康记录'
        }
      },
      {
        path:'recommend',
        name:'UserRecommend',
        component: () => import('@/views/recommend/DailyRecommend.vue'),
        meta: {
          title: '用户推荐'
        }
      },
      {
        path:'diet-plan',
        name:'UserDietPlan',
        component: () => import('@/views/diet-plan/MyDietPlan.vue'),
        meta: {
          title: '用户饮食计划'
        }
      },
    {
      path:'recommend/history',
      name:'UserDietPlanHistory',
      component: () => import('@/views/recommend/RecommendHistory.vue'),
      meta: {
        title: '用户推荐历史记录'
      }
    },
    {
      path:'profile',
      name:'UserProfile',
      component: () => import('@/views/user/Profile.vue'),
      meta: {
        title: '用户信息'
      }
    }
       ]
  },
  {
    path:'/login',
    name:'Login',
    component: () => import('@/views/login/loginPage.vue')
   },
   {
    path:'/403',
    component: () => import('@/views/error/Forbidden.vue')
   },
  {
    path:'/:pathMatch(.*)*',
    name:'NotFound',
    component: () => import('@/views/error/NotFound.vue')
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

//前置路由守卫
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')
  if(token){
    //是否为管理员
    if(isAdminUser()&&to.path==='/'){
      //如果是管理员，跳转到后台首页
      next('/admin/dashboard')
    }else if(!isAdminUser()&&to.path==='/'){
      //如果不是管理员，跳转到前台
      next('/home/index')
    }else if(to.path==='/login'){
      //如果是登录页，直接放行
      next('/')
    }else{
        if(to.matched.some(r=>r.meta.requiresAuth)){
         if(!isAdminUser()){
          next('/403')
          return
        }
      }
      next()
    }
  }else{
    if(to.path!=='/login'){
      next('/login')
      return
    }else if(to.path==='/login'){
      next()
    }
  }
  next()
})

//获取用户角色
function isAdminUser(){
  const userInfo = (JSON.parse(localStorage.getItem('userInfo'))||{})
  return Array.isArray(userInfo.roles) && userInfo.roles.includes('ADMIN')
}

export default router