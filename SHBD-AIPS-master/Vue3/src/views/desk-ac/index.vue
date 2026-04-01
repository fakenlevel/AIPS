<template>

  <HeaderNav />

  <el-scrollbar ref="scrollbarRef" height="600px" always style="width: 60%; margin: 0 auto;">

    <div ref="innerRef">
      <p v-for="ac in acs" :key="ac.updateTime" class="scrollbar-demo-item"
        @click="$router.push(`/desk-ac/detail/${ac.acid}`)">
        <span class="left-content">
            {{ ac.actitle }}
        </span>
        <span class="right-content">
          {{ formatTime(ac.updateTime) }}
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

import HeaderNav from '@/views/desk-notices/header.vue'
import { getacTitle } from '../../api/desk-api/desk-api' // 引入 API 方法

import { ref, onMounted } from 'vue'
import dayjs from 'dayjs'

interface ACItem {
  acid: number
  actitle: string
  updateTime: string
}

const formatTime = (time: string): string => {
  return dayjs(time).format('YYYY-MM-DD HH:mm:ss')
}
const acs = ref<ACItem[]>([])

onMounted(async () => {
  try {
    const response = await getacTitle()
    console.log("返回的内容=", response)
    acs.value = response.data // 假设接口返回的数据结构为 { data: [...] }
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