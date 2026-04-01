import request from '@/utils/request'

// 查询通知编辑与管理列表
export function listNotices(query) {
  return request({
    url: '/notice/notices/list',
    method: 'get',
    params: query
  })
}

// 查询通知编辑与管理详细
export function getNotices(noticeId) {
  return request({
    url: '/notice/notices/' + noticeId,
    method: 'get'
  })
}

// 新增通知编辑与管理
export function addNotices(data) {
  return request({
    url: '/notice/notices',
    method: 'post',
    data: data
  })
}

// 修改通知编辑与管理
export function updateNotices(data) {
  return request({
    url: '/notice/notices',
    method: 'put',
    data: data
  })
}

// 删除通知编辑与管理
export function delNotices(noticeId) {
  return request({
    url: '/notice/notices/' + noticeId,
    method: 'delete'
  })
}
