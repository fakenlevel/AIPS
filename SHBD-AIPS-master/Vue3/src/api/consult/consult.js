import request from '@/utils/request'

// 查询在线咨询列表
export function listConsult(query) {
  return request({
    url: '/consult/consult/list',
    method: 'get',
    params: query
  })
}

// 查询在线咨询详细
export function getConsult(consultId) {
  return request({
    url: '/consult/consult/' + consultId,
    method: 'get'
  })
}

// 新增在线咨询
export function addConsult(data) {
  return request({
    url: '/consult/consult',
    method: 'post',
    data: data
  })
}

// 修改在线咨询
export function updateConsult(data) {
  return request({
    url: '/consult/consult',
    method: 'put',
    data: data
  })
}

// 删除在线咨询
export function delConsult(consultId) {
  return request({
    url: '/consult/consult/' + consultId,
    method: 'delete'
  })
}

// ========= 客服相关的API接口 =========

// 客服上线
export function serviceOnline(serviceId) {
  return request({
    url: '/consult/consult/service/online/' + serviceId,
    method: 'post'
  })
}

// 客服下线
export function serviceOffline(serviceId) {
  return request({
    url: '/consult/consult/service/offline/' + serviceId,
    method: 'post'
  })
}

// 用户上线
export function userOnline(userId) {
  return request({
    url: '/consult/consult/user/online/' + userId,
    method: 'post'
  })
}

// 用户下线
export function userOffline(userId) {
  return request({
    url: '/consult/consult/user/offline/' + userId,
    method: 'post'
  })
}

// 发送消息
export function sendMessage(data) {
  return request({
    url: '/consult/consult/send-message',
    method: 'post',
    data: data
  })
}

// 用户轮询获取消息
export function userPollMessages(userId) {
  return request({
    url: '/consult/consult/user/poll-messages/' + userId,
    method: 'get'
  })
}

// 客服轮询获取消息
export function servicePollMessages() {
  return request({
    url: '/consult/consult/service/poll-messages',
    method: 'get'
  })
}

// 检查客服在线状态
export function getOnlineStatus() {
  return request({
    url: '/consult/consult/online-status',
    method: 'get'
  })
}