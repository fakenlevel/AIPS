import request from '@/utils/request'

// 查询测试信息列表
export function listTests(query) {
  return request({
    url: '/tests/tests/list',
    method: 'get',
    params: query
  })
}

// 查询测试信息详细
export function getTests(testId) {
  return request({
    url: '/tests/tests/' + testId,
    method: 'get'
  })
}

// 新增测试信息
export function addTests(data) {
  return request({
    url: '/tests/tests',
    method: 'post',
    data: data
  })
}

// 修改测试信息
export function updateTests(data) {
  return request({
    url: '/tests/tests',
    method: 'put',
    data: data
  })
}

// 删除测试信息
export function delTests(testId) {
  return request({
    url: '/tests/tests/' + testId,
    method: 'delete'
  })
}
