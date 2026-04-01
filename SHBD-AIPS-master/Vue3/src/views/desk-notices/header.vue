<template>
    <div class="top-nav">
      <ul>
        <li v-for="item in navItems" :key="item.id">
          <a 
            :href="item.url" 
            :class="{ active: item.isActive }"
            @click.prevent="navigate(item)"
          >
            {{ item.name }}
          </a>
        </li>
      </ul>
    </div>
  </template>
  <script lang="ts">
  import { defineComponent, onMounted, watch,computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import useUserStore from '../../store/modules/user'

export default defineComponent({
  setup() {
    const route = useRoute()
    const router = useRouter()
    const userStore = useUserStore()

    const AllnavItems = [
      { id: 1, name: '新闻', url: '/desk-news', isActive: false },
      { id: 2, name: '公告', url: '/accouncement-desk', isActive: false },
      { id: 3, name: '通知', url: '/desk-notices', isActive: false },
      { id: 4, name: '新闻发布', url: '/news', isActive: false },
      { id: 5, name: '通知发布', url: '/notices', isActive: false },
      { id: 6, name: '公告管理', url: '/ac', isActive: false }
    ]

    const navItems=computed(()=>{
      if (userStore.roles.includes('admin')) {
        return AllnavItems // 管理员显示全部
      } else {
        // 普通用户只显示前三个
        return AllnavItems.filter(item => ['新闻', '公告', '通知'].includes(item.name))
      }
    })
    // 设置激活项
    const setActiveItem = () => {
      const currentPath = route.path
      navItems.value.forEach(item => {
        item.isActive = item.url === currentPath
      })
    }

    // 页面加载时设置一次
    onMounted(() => {
      setActiveItem()
    })

    // 路由变化时更新高亮
    watch(
      () => route.path,
      () => {
        setActiveItem()
      }
    )

    // 导航方法
    const navigate = (item) => {
      if (item.url !== route.path) {
        router.push(item.url)
      }
    }

    return {
      navItems,
      navigate
    }
  }
})
  </script>
  <style scoped>
  .top-nav {
    background-color: #f8f8f8;
    border-bottom: 1px solid #ddd;
    padding: 10px 0;
  }
  
  .top-nav ul {
    list-style: none;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
  }
  
  .top-nav li {
    margin: 0 15px;
  }
  
  .top-nav a {
    text-decoration: none;
    color: #333;
    padding: 8px 12px;
    border-radius: 4px;
    transition: all 0.3s ease;
  }
  
  .top-nav a:hover,
  .top-nav a.active {
    background-color: #007bff;
    color: #fff;
  }
  </style>