import request from '@/utils/request'

export function getDietPlanList(params) {
  return request({
    url: '/diet-Plan/list',
    method: 'get',
    params
  })
}


export function getDietPlanDetail(id) {
  return request({
    url: `/diet-Plan/${id}`,
    method: 'get'
  })
}

export function deleteDietPlan(id) {
  return request({
    url: `/diet-Plan/${id}`,
    method: 'delete'
  })
}

export function createDietPlan(recordId) {
  return request({
    url: `/diet-Plan/from-recommend/${recordId}`,
    method: 'post',
  })
}

export function getMyDietPlan() {
  return request({
    url: '/diet-Plan/my',
    method: 'get'
  })
}

export function aiGeneratePlan(data) {
  return request({
    url: `/diet-Plan/ai-generate`,
    method: 'post',
    data
  })
}

export function createPlan(data) {
  return request({
    url: `/diet-Plan`,
    method: 'post',
    data
  })
}

export function completePlan(id) {
  return request({
    url: `/diet-Plan/${id}/complete`,
    method: 'put'
  })
}

export function deletePlan(id) {
  return request({
    url: `/diet-Plan/${id}`,
    method: 'delete',
  })
}