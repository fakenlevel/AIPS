import request from '@/utils/request'

// 查询medicalRecord列表
export function listMedicalRecord(query) {
  return request({
    url: '/medicalRecord/list',
    method: 'get',
    params: query
  })
}

// 查询medicalRecord详细
export function getMedicalRecord(recordId) {
  return request({
    url: '/medicalRecord/' + recordId,
    method: 'get'
  })
}

// 新增medicalRecord
export function addMedicalRecord(data) {
  return request({
    url: '/medicalRecord',
    method: 'post',
    data: data
  })
}

// 修改medicalRecord
export function updateMedicalRecord(data) {
  return request({
    url: '/medicalRecord',
    method: 'put',
    data: data
  })
}

// 删除medicalRecord
export function delMedicalRecord(recordId) {
  return request({
    url: '/medicalRecord/' + recordId,
    method: 'delete'
  })
}
