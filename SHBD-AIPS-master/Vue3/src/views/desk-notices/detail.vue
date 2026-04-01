<template>
  <HeaderNav />
  <div class="notice-detail">
    <h2 class="title">{{ notice.title }}</h2>
    <div class="meta">
      <span :class="`urgent ${urgentMap[notice.urgent]?.class || 'normal'}`">
        紧急程度：{{ urgentMap[notice.urgent]?.text || '未知' }}
      </span>
      <span>发布时间：{{ formatTime(notice.createTime) }}</span>
      <span>最后更新：{{ formatTime(notice.updateTime) }}</span>
    </div>
    <div class="content">
      <!-- 假设后端返回的 detail 字段为通知正文 -->
      {{ notice.context }}
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, onMounted,watch} from 'vue'
import { useRoute } from 'vue-router'
import dayjs from 'dayjs'
import { getNoticeDetail } from '../../api/desk-api/desk-api'
import HeaderNav from './header.vue'


const route = useRoute()
const notice = ref<any>({})
const urgentMap = {
  0: { text: '常规', class: 'normal' },
  1: { text: '加急', class: 'urgent' },
  2: { text: '紧急', class: 'emergency' }
}

const formatTime = (time: string): string => {
  return dayjs(time).format('YYYY-MM-DD HH:mm:ss')
}

const fetchNoticeDetail = async (id) => {
  try {
    const response = await getNoticeDetail(id)
    notice.value = {
      title: response.data.noticeTitle,
      urgent: response.data.urgent,
      createTime: response.data.time,
      updateTime: response.data.updateTime,
      context: response.data.context
    }
  } catch (error) {
    console.error('获取通知详情失败:', error)
  }
}

onMounted(() => {
 
  fetchNoticeDetail(route.params.id)
})



watch(
  () => route.params.id,
  (newId) => {
    if (newId) {
      fetchNoticeDetail(newId)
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
}

.content {
  line-height: 1.6;
  color: #333;
  max-width: 900px; /* 设置最大宽度 */
  margin: 0 auto;   /* 居中显示 */
  padding: 0 20px;
}

.urgent.normal {
  color: #666;
}

.urgent.urgent {
  color: orange;
}

.urgent.emergency {
  color: red;
  font-weight: bold;
}
</style>