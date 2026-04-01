<template>
  <HeaderNav />
  <div class="notice-detail">
    <h2 class="title">{{ announcement.title }}</h2>
    <div class="meta">
      <span>发布时间：{{ formatTime(announcement.publishTime) }}</span>
      <span>最后更新：{{ formatTime(announcement.updateTime) }}</span>
      <span>消息来源：{{ announcement.source || '未知' }}</span>
      <span>发布账号：{{ announcement.publisher || '系统管理员' }}</span>
    </div>
    <div class="content">
      {{ announcement.context }}
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import dayjs from 'dayjs'
import HeaderNav from '@/views/desk-notices/header.vue'
// 假设有一个获取公告详情的API方法
import { getAnnouncementDetail } from '../../api/desk-api/desk-api'

const route = useRoute()
const announcement = ref<any>({})

const formatTime = (time: string): string => {
  return dayjs(time).format('YYYY-MM-DD HH:mm:ss')
}

const fetchAnnouncementDetail = async (id) => {
  try {
    const response = await getAnnouncementDetail(id)
    console.log('获取公告详情成功:', response.data)
    const data = response.data
    announcement.value = {
      title: data.acTitle,
      publishTime: data.time,
      updateTime: data.updateTime,
      source: data.author,
      publisher: data.username,
      context: data.context
    }
  } catch (error) {
    console.error('获取公告详情失败:', error)
  }
}

onMounted(() => {
  if (route.params.id) {
    fetchAnnouncementDetail(route.params.id)
  }
})

watch(
  () => route.params.id,
  (newId) => {
    if (newId) {
      fetchAnnouncementDetail(newId)
    }
  }
)
</script>

<style scoped>
.notice-detail {
  width: 80%;
  margin: 0 auto;
  padding: 20px;
  background: #fff;
  border-radius: 6px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.title {
  text-align: center;
  max-width: 90%;
  margin: 0 auto 20px;
  font-size: 1.5rem;
}

.meta {
  display: flex;
  justify-content: space-between;
  color: #666;
  margin: 10px 0 20px;
  flex-wrap: wrap;
}

.meta span {
  flex: 1 1 45%;
  margin-bottom: 10px;
}

.content {
  line-height: 1.6;
  color: #333;
  max-width: 900px;
  margin: 0 auto;
  padding: 0 20px;
}
</style>