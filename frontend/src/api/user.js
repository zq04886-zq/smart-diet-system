import request from '@/utils/request'


// 获取用户列表
export const getUserList = (queryParams) => {
    return request({
        url: '/user/list',
        method: 'get',
        params: queryParams
    })
}

export const addUser = (data) => {
    return request({
        url: '/user',
        method: 'post',
        data: data
    })
}

export const updateUser = (data) => {
    return request({
        url: '/user',
        method: 'put',
        data: data
    })
}

export const resetPassword = (id) => {
    return request({
        url: `/user/resetPassword/${id}`,
        method: 'post',
    })
}

export const deleteUser = (id) => {
    return request({
        url: `/user/${id}`,
        method: 'delete',
    })
}
