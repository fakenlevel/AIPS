<template>

  <HeaderNav />

  <el-scrollbar ref="scrollbarRef" height="600px" always style="width: 60%; margin: 0 auto;">

    <div ref="innerRef">
      <p v-for="notice in notices" :key="notice.updateTime" class="scrollbar-demo-item"
        @click="$router.push(`/desk-notices/detail/${notice.id}`)">
        <span class="left-content">
          [{{ urgentMap[notice.urgent] }}] - {{ notice.title }}
        </span>
        <span class="right-content">
          {{ formatTime(notice.updateTime) }}
        </span>
      </p>
    </div>
  </el-scrollbar>
  <!-- 分页 -->
  <div class="pagination-container">
    <el-pagination background layout="prev, pager, next" :total="1000" />
  </div>

  <!-- <el-slider
      v-model="value"
      :max="max"
      :format-tooltip="formatTooltip"
      @input="inputSlider"
    /> -->
</template>

<script lang="ts" setup>

import HeaderNav from './header.vue'
import { getNotices } from '../../api/desk-api/desk-api' // 引入 API 方法

import { ref, onMounted } from 'vue'
import dayjs from 'dayjs'

interface NoticeItem {
  id: number
  title: string
  updateTime: string
  urgent: number
}

const formatTime = (time: string): string => {
  return dayjs(time).format('YYYY-MM-DD HH:mm:ss')
}
const notices = ref<NoticeItem[]>([])
const urgentMap = {
  0: '常规',
  1: '加急',
  2: '紧急'
}
onMounted(async () => {
  try {
    const response = await getNotices()
    console.log("返回的内容=", response)
    notices.value = response.data // 假设接口返回的数据结构为 { data: [...] }
  } catch (error) {
    console.error('获取通知失败:', error)
  }
})


</script>



<style scoped>
.scrollbar-demo-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 50px;
  margin: 10px;
  text-align: center;
  border-radius: 4px;
  background: #ffffff;
  color: #000000;

  border-bottom: 1px solid #e4e7ed;
}

.left-content {
  flex: 1;
  text-align: left;
  padding-left: normal;
}

.right-content {
  text-align: right;
  white-space: nowrap;
}

.el-slider {
  margin-top: 20px;
}
</style>

<style scoped>
.pagination-container {
  position: fixed;
  /* 固定定位 */
  bottom: 40px;
  /* 距离底部 */
  right: 40%;
  /* 距离右侧 */
  z-index: 9999;
  /* 确保在其他元素之上 */
}
</style>