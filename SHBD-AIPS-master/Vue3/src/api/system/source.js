import request from '@/utils/request'

// 查询数据源列表
export function listSource(query) {
  return request({
    url: '/system/source/list',
    method: 'get',
    params: query
  })
}

// 查询数据源详细
export function getSource(sourceId) {
  return request({
    url: '/system/source/' + sourceId,
    method: 'get'
  })
}

// 新增数据源
export function addSource(data) {
  return request({
    url: '/system/source',
    method: 'post',
    data: data
  })
}

// 修改数据源
export function updateSource(data) {
  return request({
    url: '/system/source',
    method: 'put',
    data: data
  })
}

// 删除数据源
export function delSource(sourceId) {
  return request({
    url: '/system/source/' + sourceId,
    method: 'delete'
  })
}
