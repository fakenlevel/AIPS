import request from '@/utils/request'

// 查询反馈处理列表
export function listReslove(query) {
  return request({
    url: '/UserService/reslove/list',
    method: 'get',
    params: query
  })
}

// 查询反馈处理详细
export function getReslove(fdId) {
  return request({
    url: '/UserService/reslove/' + fdId,
    method: 'get'
  })
}

// 新增反馈处理
export function addReslove(data) {
  return request({
    url: '/UserService/reslove',
    method: 'post',
    data: data
  })
}

// 修改反馈处理
export function updateReslove(data) {
  return request({
    url: '/UserService/reslove',
    method: 'put',
    data: data
  })
}

// 删除反馈处理
export function delReslove(fdId) {
  return request({
    url: '/UserService/reslove/' + fdId,
    method: 'delete'
  })
}
