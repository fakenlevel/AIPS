import request from '@/utils/request'

// 查询政策查询列表
export function listPolicy(query) {
  return request({
    url: '/policy/policy/list',
    method: 'get',
    params: query
  })
}

// 查询政策查询详细
export function getPolicy(policyId) {
  return request({
    url: '/policy/policy/' + policyId,
    method: 'get'
  })
}

// 新增政策查询
export function addPolicy(data) {
  return request({
    url: '/policy/policy',
    method: 'post',
    data: data
  })
}

// 修改政策查询
export function updatePolicy(data) {
  return request({
    url: '/policy/policy',
    method: 'put',
    data: data
  })
}

// 删除政策查询
export function delPolicy(policyId) {
  return request({
    url: '/policy/policy/' + policyId,
    method: 'delete'
  })
}
