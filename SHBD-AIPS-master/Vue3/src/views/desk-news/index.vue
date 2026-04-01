<template>
    <HeaderNav />
    <div class="news-home">
      <!-- 上部：滚动图片和横向标题 -->
      <div class="top-section">
        <!-- 左侧滚动图片 -->
        <div class="scroll-images">
          <div class="scroll-container">
            <!-- 添加 ref 属性，与脚本中的 scrollContent 绑定 -->
            <div class="scroll-content" ref="scrollContent">
              <a
                  v-for="(image, index) in imageList"
                  :key="index"
                  class="image-item"
                  @click="() => { logNewsClick(image.id); openLink(image.link); }"
              >
                <img :src="image.url" :alt="image.title" />
                <div class="image-title">{{ image.title }}</div>
              </a>
            </div>
          </div>
        </div>

        <!-- 右侧横向标题 -->
        <div class="news-titles">
          <div class="hot-news">全国卫生新闻</div>
          <a
              v-for="(title, index) in hotTitles"
              :key="index"
              class="title-item"
              @click="() => { logNewsClick(title.id); openLink(title.link); }"
          >
          {{ title.title }}
          </a>
        </div>
      </div>

      <!-- 分割线 -->
      <div class="divider">
        <span>地方新闻</span>
      </div>

      <!-- 下部：三栏布局 -->
      <div class="bottom-section">
        <!-- 左侧图片 -->
        <!-- 左侧图片区域（支持多张图片） -->
        <!-- 左侧图片区域（滚动版） -->
        <div class="left-panel">
          <!-- 新增：滚动容器 -->
          <div class="featured-scroll-container">
            <!-- 新增：滚动内容容器（绑定ref） -->
            <div class="featured-scroll-content" ref="featuredScrollContent">
              <a
                  v-for="(item, index) in featuredImage"
                  :key="item.id"
                  class="featured-image"
                  @click="() => { logNewsClick(item.id); openLink(item.link); }"
              >
              <img :src="item.url" :alt="item.title" />
              <div class="featured-title">{{ item.title }}</div>
              </a>
            </div>
          </div>
        </div>

        <!-- 中间横向标题 -->
        <div class="center-panel">
          <div class="local-news">本地要闻</div>
          <a
              v-for="(news, index) in localNews"
              :key="index"
              class="news-item"
              @click="() => { logNewsClick(news.id); openLink(news.link); }"
          >
          {{ news.title }}
          </a>
        </div>

        <!-- 右侧竖栏 -->
        <div class="right-panel">
          <div class="recommendation">近期热点</div>
          <a
              v-for="(rec, index) in recommendations"
              :key="index"
              class="rec-item"
              @click="() => { logNewsClick(rec.id); openLink(rec.link); }"
          >
          {{ rec.title }}
          </a>
        </div>
      </div>
    </div>
  </template>

  <script lang="ts" setup>
  import { ref, onMounted, onUnmounted } from 'vue'
  import HeaderNav from '@/views/desk-notices/header.vue'
  import { fetchNewsData } from '@/api/desk-api/desk-api.js';
  import {logNews} from '@/api/desk-api/desk-api.js'

   const imageList = ref<ACItem[]>([])

   interface ACItem {
   id:number
   url: string
   title: string
   updateTime: string
   link: string
 }

   const loading = ref(true)


   onMounted(async () => {
   try {
     const response = await fetchNewsData(0)
     console.log("返回的内容=", response)
     imageList.value = response.data // 假设接口返回的数据结构为 { data: [...] }
   } catch (error) {
     console.error('获取新闻失败:', error)
   }
 })

  // 点击新闻时调用的接口（参数：新闻ID）
  const logNewsClick = async (newsId: number) => {
    try {
      await logNews(newsId); // 后端接口地址及参数
    } catch (error) {
      console.error('点击日志接口调用失败:', error);
    }
  };



  // 模拟数据 - 右侧横向标题
  interface ACItem2 {
  id:number
  title: string
  link:string
  updateTime: string
}
 const hotTitles = ref<ACItem2[]>([])

 onMounted(async () => {
   try {
     const response = await fetchNewsData(1)
     console.log("返回的内容=", response)
     hotTitles.value = response.data // 假设接口返回的数据结构为 { data: [...] }
   } catch (error) {
     console.error('获取新闻失败:', error)
   }
 })

   const featuredImage = ref<ACItem[]>([])

   onMounted(async () => {
   try {
     const response = await fetchNewsData(2)
     console.log("返回的内容=", response)
     featuredImage.value = response.data // 假设接口返回的数据结构为 { data: [...] }
   } catch (error) {
     console.error('获取新闻失败:', error)
   }
 })

  // 新增一个通用跳转方法（处理类型问题）
  const openLink = (url: string) => {
    // 直接使用 window.open，通过 as 断言类型（解决标红）
    (window as Window).open(url, '_blank');
  };

  // 新增中间新闻和右侧推荐的数据类型
  interface LocalNewsItem {
    id: number;
    title: string;
    link: string;
    updateTime?: string;
  }

  interface RecommendationItem {
    id: number;
    title: string;
    link: string;
    updateTime?: string;
  }

  const localNews = ref<LocalNewsItem[]>([]);
  const recommendations = ref<RecommendationItem[]>([]);
  // 中间新闻数据请求
  onMounted(async () => {
    try {
      const response = await fetchNewsData(3);
      console.log("本地要闻数据=", response);
      localNews.value = response.data;
    } catch (error) {
      console.error('获取本地要闻失败:', error);
    }
  });

  // 右侧推荐数据请求
  onMounted(async () => {
    try {
      const response = await fetchNewsData(4);
      console.log("近期热点数据=", response);
      recommendations.value = response.data;
    } catch (error) {
      console.error('获取近期热点失败:', error);
    }
  });

  // 滚动图片相关逻辑
  let scrollInterval: number | null = null
  const scrollContent = ref<HTMLElement | null>(null)

  const startScrolling = () => {
    if (scrollContent.value) {
      let position = 0
      scrollInterval = window.setInterval(() => {
        position -= 1
        if (position <= -scrollContent.value!.scrollWidth + scrollContent.value!.parentElement!.clientWidth) {
          position = 0;
        }
        scrollContent.value!.style.transform = `translateX(${position}px)`
      }, 30)
    }
  }
  // 新增：左下角图片滚动相关
  let featuredScrollInterval: number | null = null;
  const featuredScrollContent = ref<HTMLElement | null>(null);

  // 左下角图片滚动逻辑
  const startFeaturedScroll = () => {
    if (featuredScrollContent.value) {
      let position = 0;
      const containerWidth = featuredScrollContent.value.parentElement?.clientWidth || 0;
      const contentWidth = featuredScrollContent.value.scrollWidth;

      // 内容不足容器宽度时不滚动
      if (contentWidth <= containerWidth) return;

      featuredScrollInterval = window.setInterval(() => {
        position -= 1;
        if (position <= -contentWidth + containerWidth) {
          position = 0;
        }
        featuredScrollContent.value!.style.transform = `translateX(${position}px)`;
      }, 30); // 滚动速度（30ms/步）
    }
  };

  // 停止左下角滚动
  const stopFeaturedScroll = () => {
    if (featuredScrollInterval) {
      clearInterval(featuredScrollInterval);
    }
  };

  // 调整挂载时的逻辑
  onMounted(() => {
    startScrolling(); // 原有上部滚动
    startFeaturedScroll(); // 新增左下角滚动
  });

  // 调整卸载时的逻辑
  onUnmounted(() => {
    if (scrollInterval) clearInterval(scrollInterval);
    if (featuredScrollInterval) clearInterval(featuredScrollInterval); // 新增
  });

  onMounted(() => {
    // 初始化滚动效果
    startScrolling()
  })

  onUnmounted(() => {
    // 清除定时器
    if (scrollInterval) {
      clearInterval(scrollInterval)
    }
  })
  </script>

  <style scoped>
  .news-home {
    width: 90%;
    max-width: 1200px;
    margin: 20px auto;
    padding: 20px;
    background: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  }

  /* 上部分区样式 */
  .top-section {
    display: flex;
    gap: 30px;
    margin-bottom: 30px;
  }

  .scroll-images {
    flex: 3;
    position: relative;
    overflow: hidden;
    height: 300px;
    border-radius: 6px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }

  .scroll-container {
    width: 100%;
    height: 100%;
    position: relative;
    overflow: hidden;
  }

  .scroll-content {
    display: flex;
    position: absolute;
    left: 0;
    top: 0;
    height: 100%;
    transition: transform 0.3s linear;
  }

  .image-item {
    display: block;
    width: 400px;
    height: 100%;
    margin-right: 15px;
    position: relative;
    overflow: hidden;
    border-radius: 4px;
    flex-shrink: 0;
  }

  .image-item img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
  }

  .image-item:hover img {
    transform: scale(1.05);
  }

  .image-title {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background: rgba(0, 0, 0, 0.7);
    color: white;
    padding: 12px;
    font-size: 16px;
    font-weight: 500;
  }

  .news-titles {
    flex: 2;
    display: flex;
    flex-direction: column;
    gap: 15px;
  }

  .hot-news {
    font-size: 20px;
    font-weight: bold;
    color: #e03d3e;
    padding-bottom: 10px;
    border-bottom: 2px solid #e03d3e;
    margin-bottom: 15px;
  }

  .title-item {
    display: block;
    padding: 10px 15px;
    background: #f8f9fa;
    border-radius: 4px;
    color: #333;
    font-size: 16px;
    transition: all 0.2s ease;
    text-decoration: none;
  }

  .title-item:hover {
    background: #e9ecef;
    transform: translateX(5px);
    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
  }

  /* 分割线样式 */
  .divider {
    position: relative;
    height: 1px;
    background-color: #ddd;
    margin: 40px 0;
    text-align: center;
  }

  .divider span {
    position: relative;
    top: -12px;
    background-color: white;
    padding: 0 20px;
    color: #333;
    font-size: 18px;
    font-weight: bold;
    text-transform: uppercase;
    letter-spacing: 2px;
  }

  /* 下部分区样式 */
  .bottom-section {
    display: flex;
    gap: 25px;
  }

  .left-panel {
    flex: 3;
    position: relative; /* 新增：作为滚动容器参考 */
    overflow: hidden; /* 新增：隐藏超出容器的内容 */
    height: 300px; /* 保持高度 */
  }

  /* 新增：左下角滚动容器样式 */
  .featured-scroll-container {
    width: 100%;
    height: 100%;
    position: relative;
    overflow: hidden; /* 隐藏滚动条 */
  }

  /* 新增：左下角滚动内容样式 */
  .featured-scroll-content {
    display: flex; /* 图片横向排列 */
    position: absolute;
    left: 0;
    top: 0;
    height: 100%;
    transition: transform 0.3s linear; /* 平滑滚动 */
  }

  /* 调整.featured-image样式 */
  .featured-image {
    display: block;
    position: relative;
    height: 100%; /* 占满容器高度 */
    min-width: 80%; /* 每张图占容器80%宽度（可调整） */
    margin-right: 20px; /* 图片间距 */
    border-radius: 6px;
    overflow: hidden;
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
    flex-shrink: 0; /* 禁止压缩图片 */
  }


  .featured-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
  }

  .featured-image:hover img {
    transform: scale(1.03);
  }

  .featured-title {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background: rgba(0, 0, 0, 0.7);
    color: white;
    padding: 15px;
    font-size: 18px;
    font-weight: 600;
  }

  .center-panel {
    flex: 4;
    display: flex;
    flex-direction: column;
  }

  .local-news {
    font-size: 20px;
    font-weight: bold;
    color: #2c6ecb;
    padding-bottom: 10px;
    border-bottom: 2px solid #2c6ecb;
    margin-bottom: 20px;
  }

  .news-item {
    display: block;
    padding: 12px 15px;
    margin-bottom: 12px;
    background: #f8f9fa;
    border-left: 3px solid #2c6ecb;
    color: #333;
    font-size: 16px;
    text-decoration: none;
    transition: all 0.2s ease;
  }

  .news-item:hover {
    background: #e9ecef;
    transform: translateX(5px);
    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
  }

  .right-panel {
    flex: 2;
    display: flex;
    flex-direction: column;
    background: #f8f9fa;
    border-radius: 6px;
    padding: 20px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  }

  .recommendation {
    font-size: 20px;
    font-weight: bold;
    color: #28a745;
    padding-bottom: 10px;
    border-bottom: 2px solid #28a745;
    margin-bottom: 20px;
  }

  .rec-item {
    display: block;
    padding: 12px 0;
    border-bottom: 1px dashed #dee2e6;
    color: #495057;
    font-size: 15px;
    text-decoration: none;
    transition: all 0.2s ease;
  }

  .rec-item:last-child {
    border-bottom: none;
  }

  .rec-item:hover {
    color: #28a745;
    transform: translateX(3px);
  }

  /* 响应式设计 */
  @media (max-width: 992px) {
    .top-section {
      flex-direction: column;
    }

    .bottom-section {
      flex-direction: column;
    }

    .scroll-images {
      height: 250px;
    }

    .image-item {
      width: 350px;
    }
  }

  @media (max-width: 768px) {
    .news-home {
      width: 95%;
      padding: 15px;
    }

    .scroll-images {
      height: 200px;
    }

    .image-item {
      width: 300px;
    }

    .featured-image {
      height: 250px;
    }
  }
  </style>
