<template>
  <router-view />
  <!-- 全局AI客服悬浮窗 -->
  <AICustomerService />
</template>

<script setup>
import useSettingsStore from '@/store/modules/settings'
import AICustomerService from '@/components/AICustomerService'
import { handleThemeStyle } from '@/utils/theme'
import { nextTick, onMounted } from 'vue'

onMounted(() => {
  nextTick(() => {
    // 初始化主题样式
    handleThemeStyle(useSettingsStore().theme)
  })
})
</script>
