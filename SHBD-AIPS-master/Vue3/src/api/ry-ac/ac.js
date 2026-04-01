import request from '@/utils/request'

// 查询公告信息列表
export function listAc(query) {
  return request({
    url: '/ry-ac/ac/list',
    method: 'get',
    params: query
  })
}

// 查询公告信息详细
export function getAc(acId) {
  return request({
    url: '/ry-ac/ac/' + acId,
    method: 'get'
  })
}

// 新增公告信息
export function addAc(data) {
  return request({
    url: '/ry-ac/ac',
    method: 'post',
    data: data
  })
}

// 修改公告信息
export function updateAc(data) {
  return request({
    url: '/ry-ac/ac',
    method: 'put',
    data: data
  })
}

// 删除公告信息
export function delAc(acId) {
  return request({
    url: '/ry-ac/ac/' + acId,
    method: 'delete'
  })
}
