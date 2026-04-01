import request from '@/utils/request'

// 查询问答列表
export function listQa(query) {
  return request({
    url: '/qa/qa/list',
    method: 'get',
    params: query
  })
}

// 查询问答详细
export function getQa(qaId) {
  return request({
    url: '/qa/qa/' + qaId,
    method: 'get'
  })
}

// 新增问答
export function addQa(data) {
  return request({
    url: '/qa/qa',
    method: 'post',
    data: data
  })
}

// 修改问答
export function updateQa(data) {
  return request({
    url: '/qa/qa',
    method: 'put',
    data: data
  })
}

// 删除问答
export function delQa(qaId) {
  return request({
    url: '/qa/qa/' + qaId,
    method: 'delete'
  })
}
