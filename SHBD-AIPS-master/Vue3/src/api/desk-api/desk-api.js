import request from '@/utils/request' // 根据你的项目引入对应的 request 工具

// 获取所有通知标题和更新时间（按更新时间排序）
export function getNotices() {
    return request({
      url: '/portal/findTitlesWithUpdateTime', // 根据 PortalController 中的路由配置
      method: 'get'
    })
  }



export function getNoticeDetail(id) {
  return request({
    url: `/portal/detail/${id}`,
    method: 'get'
  })
}

export function getacTitle(){
  return request({
    url: '/acPortal//getAcTitle',
    method: 'get'
  })
}

export function getAnnouncementDetail(id1){
  return request({
    url:`/acPortal/getAcDetail/${id1}`,
    method:'get'
  })
}


export function fetchNewsData(area){
  return request({
    url:`/newsportal/getNews/${area}`,
    method:'get'
  })
}

export function logNews(id){
  return request({
    url:`/newsportal/log/${id}`,
    method:'post'
  })
}
