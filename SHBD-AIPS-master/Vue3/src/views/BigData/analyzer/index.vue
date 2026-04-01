<template>
  <div class="app-container">
    <el-card class="box-card">
      <template #header>
        <div class="card-header">
          <span>健康数据分析</span>
          <div>
            <el-button type="primary" @click="startAnalysis" :loading="analyzing" v-if="status === 'not_started' || status === 'completed' || status === 'failed'">开始分析</el-button>
            <el-button type="warning" @click="resetAnalysis" :loading="resetting">重置分析</el-button>
            <el-button type="success" @click="fetchAnalysisData" :loading="loading">刷新数据</el-button>
          </div>
        </div>
      </template>

      <!-- 分析配置表单 -->
      <el-form 
        :model="analysisForm" 
        ref="analysisFormRef" 
        label-width="120px" 
        v-if="status === 'not_started' || status === 'completed' || status === 'failed'"
        class="analysis-form"
      >
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="样本比例">
              <el-slider 
                v-model="analysisForm.sample_ratio" 
                :min="0.1" 
                :max="1" 
                :step="0.1" 
                show-input 
                show-input-controls="false"
              />
            </el-form-item>
          </el-col>
          <el-col :span="6">
            <el-form-item label="K值最小值">
              <el-input-number 
                v-model="analysisForm.k_min" 
                :min="2" 
                :max="10" 
                controls-position="right"
              />
            </el-form-item>
          </el-col>
          <el-col :span="6">
            <el-form-item label="K值最大值">
              <el-input-number 
                v-model="analysisForm.k_max" 
                :min="analysisForm.k_min + 1" 
                :max="20" 
                controls-position="right"
              />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <!-- 分析状态显示 -->
      <el-alert 
        v-if="status === 'running'" 
        title="分析进行中" 
        type="info" 
        show-icon
        :closable="false"
        class="analysis-status"
      >
        <template #default>
          <div class="status-content">
            <p>数据分析正在进行中，请耐心等待...</p>
            <p v-if="currentStep" class="current-step">当前步骤: {{ currentStep }}</p>
            <el-progress :percentage="progress" :indeterminate="true" />
          </div>
        </template>
      </el-alert>

      <el-alert 
        v-if="status === 'failed'" 
        title="分析失败" 
        type="error" 
        show-icon
        :closable="false"
        class="analysis-status"
      >
        <template #default>
          <div class="status-content">
            <p>数据分析失败: {{ errorMessage }}</p>
          </div>
        </template>
      </el-alert>
    </el-card>

    <!-- 分析结果展示 -->
    <el-card class="box-card" v-if="status === 'completed'" style="margin-top: 20px;">
      <template #header>
        <div class="card-header">
          <span>健康数据分析结果</span>
        </div>
      </template>

      <el-tabs v-model="activeTab" class="analysis-tabs" @tab-change="handleTabChange">
        <!-- 概览 Tab -->
        <el-tab-pane label="分析概览" name="overview">
          <el-row :gutter="20">
            <el-col :span="6">
              <el-card class="stat-card">
                <div class="stat-content">
                  <div class="stat-title">数据行数</div>
                  <div class="stat-value">{{ summary.data_load?.row_count || 0 }}</div>
                </div>
              </el-card>
            </el-col>
            <el-col :span="6">
              <el-card class="stat-card">
                <div class="stat-content">
                  <div class="stat-title">数据列数</div>
                  <div class="stat-value">{{ summary.data_load?.column_count || 0 }}</div>
                </div>
              </el-card>
            </el-col>
            <el-col :span="6">
              <el-card class="stat-card">
                <div class="stat-content">
                  <div class="stat-title">最佳K值</div>
                  <div class="stat-value">{{ summary.k_selection?.best_k || 0 }}</div>
                </div>
              </el-card>
            </el-col>
            <el-col :span="6">
              <el-card class="stat-card">
                <div class="stat-content">
                  <div class="stat-title">特征数量</div>
                  <div class="stat-value">{{ summary.feature_selection?.selected_features_count || 0 }}</div>
                </div>
              </el-card>
            </el-col>
          </el-row>

          <el-row :gutter="20" style="margin-top: 20px;">
            <el-col :span="12">
              <el-card shadow="hover">
                <div ref="provinceChart" class="chart-container"></div>
              </el-card>
            </el-col>
            <el-col :span="12">
              <el-card shadow="hover">
                <div ref="genderChart" class="chart-container"></div>
              </el-card>
            </el-col>
          </el-row>

          <el-row :gutter="20" style="margin-top: 20px;">
            <el-col :span="24">
              <el-card shadow="hover">
                <div ref="diseaseChart" class="chart-container"></div>
              </el-card>
            </el-col>
          </el-row>
        </el-tab-pane>

        <!-- 聚类分析 Tab -->
        <el-tab-pane label="聚类分析" name="clustering">
          <el-row :gutter="20">
            <el-col :span="24">
              <el-card shadow="hover">
                <div ref="clusterDistributionChart" class="chart-container"></div>
              </el-card>
            </el-col>
          </el-row>

          <el-row :gutter="20" style="margin-top: 20px;">
            <el-col :span="12">
              <el-card shadow="hover">
                <div ref="clusterDiseasesChart" class="chart-container"></div>
              </el-card>
            </el-col>
            <el-col :span="12">
              <el-card shadow="hover">
                <div ref="clusterProvinceChart" class="chart-container"></div>
              </el-card>
            </el-col>
          </el-row>

          <el-row :gutter="20" style="margin-top: 20px;">
            <el-col :span="12">
              <el-card shadow="hover">
                <div ref="clusterGenderChart" class="chart-container"></div>
              </el-card>
            </el-col>
            <el-col :span="12">
              <el-card shadow="hover">
                <div ref="clusterAgeChart" class="chart-container"></div>
              </el-card>
            </el-col>
          </el-row>

          <!-- 聚类详情 -->
          <el-row :gutter="20" style="margin-top: 20px;">
            <el-col :span="24">
              <el-card shadow="hover">
                <template #header>
                  <div class="card-header">
                    <span>聚类详情</span>
                  </div>
                </template>
                <el-table :data="clusterDetails" style="width: 100%" border>
                  <el-table-column prop="cluster_id" label="聚类ID" width="80" align="center"></el-table-column>
                  <el-table-column prop="sample_count" label="样本数" width="100" align="center"></el-table-column>
                  <el-table-column label="主要年龄段" min-width="200">
                    <template #default="scope">
                      <div v-for="(percentage, ageGroup) in scope.row.age_distribution" :key="ageGroup">
                        {{ ageGroup }}: {{ (percentage * 100).toFixed(1) }}%
                      </div>
                    </template>
                  </el-table-column>
                  <el-table-column label="主要疾病" min-width="250">
                    <template #default="scope">
                      <div v-for="disease in scope.row.top_diseases" :key="disease.name">
                        {{ disease.name }}: {{ (disease.prevalence * 100).toFixed(1) }}%
                      </div>
                    </template>
                  </el-table-column>
                  <el-table-column label="主要省份" min-width="150">
                    <template #default="scope">
                      <div v-if="scope.row.main_province">
                        {{ scope.row.main_province.name }} ({{ scope.row.main_province.percentage.toFixed(1) }}%)
                      </div>
                    </template>
                  </el-table-column>
                  <el-table-column label="建议" min-width="300">
                    <template #default="scope">
                      <div v-if="scope.row.age_recommendation" class="recommendation-item">
                        <el-tag type="primary" size="small" effect="dark">年龄建议</el-tag>
                        <span class="recommendation-text">{{ scope.row.age_recommendation }}</span>
                      </div>
                      <div v-if="scope.row.disease_recommendation" class="recommendation-item">
                        <el-tag type="warning" size="small" effect="dark">疾病建议</el-tag>
                        <span class="recommendation-text">{{ scope.row.disease_recommendation }}</span>
                      </div>
                      <div v-if="scope.row.province_recommendation" class="recommendation-item">
                        <el-tag type="success" size="small" effect="dark">地区建议</el-tag>
                        <span class="recommendation-text">{{ scope.row.province_recommendation }}</span>
                      </div>
                      <div v-if="scope.row.gender_recommendation" class="recommendation-item">
                        <el-tag type="info" size="small" effect="dark">性别建议</el-tag>
                        <span class="recommendation-text">{{ scope.row.gender_recommendation }}</span>
                      </div>
                    </template>
                  </el-table-column>
                </el-table>
              </el-card>
            </el-col>
          </el-row>
        </el-tab-pane>

        <!-- 可视化 Tab -->
        <el-tab-pane label="可视化结果" name="visualizations">
          <el-row :gutter="20">
            <el-col :span="24">
              <el-card shadow="hover">
                <template #header>
                  <div class="card-header">
                    <span>K值选择结果</span>
                  </div>
                </template>
                <div ref="kSelectionChart" class="chart-container"></div>
              </el-card>
            </el-col>
          </el-row>

          <el-row :gutter="20" style="margin-top: 20px;">
            <el-col :span="12" v-for="visName in visualizationNames" :key="visName">
              <el-card shadow="hover">
                <template #header>
                  <div class="card-header">
                    <span>{{ getVisualizationTitle(visName) }}</span>
                  </div>
                </template>
                <div class="image-container">
                  <img :src="getVisualizationUrl(visName)" :alt="visName" class="visualization-image">
                </div>
              </el-card>
            </el-col>
          </el-row>
        </el-tab-pane>
      </el-tabs>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick, reactive, onBeforeUnmount } from 'vue'
import * as echarts from 'echarts'
import AnalyzerService from '@/api/system/analyzer.js'

// 响应式数据
const activeTab = ref('overview')
const loading = ref(false)
const analyzing = ref(false)
const resetting = ref(false)
const status = ref('not_started') // not_started, running, completed, failed
const progress = ref(0)
const currentStep = ref('')
const errorMessage = ref('')
const summary = ref({})
const clusters = ref({})
const visualizationNames = ref([])
const clusterDetails = ref([])
const echartsData = ref({})

// 分析配置表单
const analysisForm = reactive({
  sample_ratio: 1.0,
  k_min: 2,
  k_max: 10
})

// 图表引用
const provinceChart = ref(null)
const genderChart = ref(null)
const diseaseChart = ref(null)
const clusterDistributionChart = ref(null)
const clusterDiseasesChart = ref(null)
const clusterProvinceChart = ref(null)
const clusterGenderChart = ref(null)
const clusterAgeChart = ref(null)
const kSelectionChart = ref(null)

// 图表实例
let provinceChartInstance = null
let genderChartInstance = null
let diseaseChartInstance = null
let clusterDistributionChartInstance = null
let clusterDiseasesChartInstance = null
let clusterProvinceChartInstance = null
let clusterGenderChartInstance = null
let clusterAgeChartInstance = null
let kSelectionChartInstance = null

// 开始分析
const startAnalysis = async () => {
  analyzing.value = true
  errorMessage.value = ''
  currentStep.value = ''
  try {
    // 启动分析
    await AnalyzerService.startAnalysis({
      sample_ratio: analysisForm.sample_ratio,
      k_min: analysisForm.k_min,
      k_max: analysisForm.k_max
    })
    
    // 更新状态
    status.value = 'running'
    progress.value = 0
    
    // 轮询分析状态
    AnalyzerService.pollAnalysisStatus((currentStatus, data) => {
      status.value = currentStatus
      if (currentStatus === 'running') {
        // 使用后端提供的进度和步骤信息
        progress.value = data.progress || 0
        currentStep.value = data.current_step || ''
      } else if (currentStatus === 'completed') {
        progress.value = 100
        currentStep.value = '分析完成'
        // 分析完成后获取数据
        setTimeout(() => {
          fetchAnalysisData()
        }, 1000) // 等待1秒确保后端完全处理完毕
      } else if (currentStatus === 'failed') {
        errorMessage.value = data.error || '分析失败'
      }
    }).catch(error => {
      status.value = 'failed'
      errorMessage.value = error.message || '分析过程出错'
    })
  } catch (error) {
    console.error('启动分析失败:', error)
    status.value = 'failed'
    errorMessage.value = error.message || '启动分析失败'
  } finally {
    analyzing.value = false
  }
}

// 重置分析
const resetAnalysis = async () => {
  resetting.value = true
  try {
    await AnalyzerService.resetAnalysis()
    status.value = 'not_started'
    summary.value = {}
    clusters.value = {}
    visualizationNames.value = []
    clusterDetails.value = []
    echartsData.value = {}
    progress.value = 0
    currentStep.value = ''
  } catch (error) {
    console.error('重置分析失败:', error)
  } finally {
    resetting.value = false
  }
}

// 获取分析数据
const fetchAnalysisData = async () => {
  loading.value = true
  errorMessage.value = ''
  try {
    // 获取分析状态
    const statusResponse = await AnalyzerService.getAnalysisStatus()
    status.value = statusResponse.data.status
    
    if (status.value === 'completed') {
      // 获取分析摘要
      const summaryResponse = await AnalyzerService.getAnalysisSummary()
      if (summaryResponse.data.status === 'completed') {
        summary.value = summaryResponse.data.summary || {}
      }

      // 获取聚类结果
      const clustersResponse = await AnalyzerService.getClusteringResults()
      if (clustersResponse.data.status === 'completed') {
        clusters.value = clustersResponse.data.clusters || {}
        clusterDetails.value = Object.keys(clusters.value.details || {}).map(key => ({
          cluster_id: key,
          ...clusters.value.details[key]
        }))
      }

      // 获取ECharts数据
      const echartsResponse = await AnalyzerService.getEChartsData()
      if (echartsResponse.data.status === 'completed') {
        echartsData.value = echartsResponse.data.echarts_data || {}
      }

      // 获取可视化名称
      const visNamesResponse = await AnalyzerService.getVisualizationNames()
      if (visNamesResponse.data.status === 'success') {
        visualizationNames.value = visNamesResponse.data.visualizations || []
      }

      // 等待DOM更新后绘制图表
      await nextTick()
      drawCharts()
    } else if (status.value === 'failed') {
      errorMessage.value = statusResponse.data.error || '分析失败'
    } else if (status.value === 'running') {
      errorMessage.value = '分析仍在进行中，请稍后再试'
    }
  } catch (error) {
    console.error('获取分析数据失败:', error)
    status.value = 'failed'
    errorMessage.value = error.message || '获取分析数据失败'
  } finally {
    loading.value = false
  }
}

// 绘制所有图表
const drawCharts = () => {
  // 使用nextTick确保DOM更新完成后再绘制图表
  nextTick(() => {
    try {
      console.log('开始绘制图表...')
      drawProvinceChart()
      drawGenderChart()
      drawDiseaseChart()
      drawClusterDistributionChart()
      drawClusterDiseasesChart()
      drawClusterProvinceChart()
      drawClusterGenderChart()
      drawClusterAgeChart()
      drawKSelectionChart()
      console.log('图表绘制完成')
    } catch (error) {
      console.error('绘制图表时出错:', error)
    }
   
  })
}

// 为每个图表绘制函数添加DOM元素检查
// 绘制省份分布图
const drawProvinceChart = () => {
  if (!provinceChart.value) return

  // 更可靠的DOM元素检查
  const container = provinceChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawProvinceChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (provinceChartInstance) {
    if (typeof provinceChartInstance.isDisposed === 'function' && !provinceChartInstance.isDisposed()) {
      provinceChartInstance.dispose()
    } else if (typeof provinceChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      provinceChartInstance.dispose()
    }
  }

  provinceChartInstance = echarts.init(container)
  
  const provinceData = summary.value.province_distribution || []
  
  // 检查是否有数据
  if (provinceData.length === 0) {
    const option = {
      title: {
        text: '省份分布',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'value'
      },
      series: [{
        type: 'bar',
        data: []
      }],
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    provinceChartInstance.setOption(option)
    return
  }
  
  const option = {
    title: {
      text: '省份分布'
    },
    tooltip: {},
    xAxis: {
      type: 'category',
      data: provinceData.map(item => item.province)
    },
    yAxis: {
      type: 'value'
    },
    series: [{
      type: 'bar',
      data: provinceData.map(item => item.count)
    }]
  }
  
  provinceChartInstance.setOption(option)
}

// 绘制性别分布图
const drawGenderChart = () => {
  if (!genderChart.value) return

  // 更可靠的DOM元素检查
  const container = genderChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawGenderChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (genderChartInstance) {
    if (typeof genderChartInstance.isDisposed === 'function' && !genderChartInstance.isDisposed()) {
      genderChartInstance.dispose()
    } else if (typeof genderChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      genderChartInstance.dispose()
    }
  }

  genderChartInstance = echarts.init(container)
  
  const genderData = summary.value.gender_distribution || []
  
  // 检查是否有数据
  if (genderData.length === 0) {
    const option = {
      title: {
        text: '性别分布',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'value'
      },
      series: [{
        type: 'bar',
        data: []
      }],
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    genderChartInstance.setOption(option)
    return
  }
  
  const option = {
    title: {
      text: '性别分布'
    },
    tooltip: {},
    xAxis: {
      type: 'category',
      data: genderData.map(item => item.gender)
    },
    yAxis: {
      type: 'value'
    },
    series: [{
      type: 'bar',
      data: genderData.map(item => item.count)
    }]
  }
  
  genderChartInstance.setOption(option)
}

// 绘制疾病分布图
const drawDiseaseChart = () => {
  if (!diseaseChart.value) return

  // 更可靠的DOM元素检查
  const container = diseaseChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawDiseaseChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (diseaseChartInstance) {
    if (typeof diseaseChartInstance.isDisposed === 'function' && !diseaseChartInstance.isDisposed()) {
      diseaseChartInstance.dispose()
    } else if (typeof diseaseChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      diseaseChartInstance.dispose()
    }
  }

  diseaseChartInstance = echarts.init(container)
  
  const diseaseData = summary.value.disease_distribution || []
  
  // 检查是否有数据
  if (diseaseData.length === 0) {
    const option = {
      title: {
        text: '疾病分布（前10）',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'value'
      },
      series: [{
        type: 'bar',
        data: []
      }],
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    diseaseChartInstance.setOption(option)
    return
  }
  
  const option = {
    title: {
      text: '疾病分布（前10）'
    },
    tooltip: {},
    xAxis: {
      type: 'category',
      data: diseaseData.map(item => item.disease)
    },
    yAxis: {
      type: 'value'
    },
    series: [{
      type: 'bar',
      data: diseaseData.map(item => item.count)
    }]
  }
  
  diseaseChartInstance.setOption(option)
}

// 绘制聚类分布图
const drawClusterDistributionChart = () => {
  if (!clusterDistributionChart.value) return

  // 更可靠的DOM元素检查
  const container = clusterDistributionChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawClusterDistributionChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (clusterDistributionChartInstance) {
    if (typeof clusterDistributionChartInstance.isDisposed === 'function' && !clusterDistributionChartInstance.isDisposed()) {
      clusterDistributionChartInstance.dispose()
    } else if (typeof clusterDistributionChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      clusterDistributionChartInstance.dispose()
    }
  }

  clusterDistributionChartInstance = echarts.init(container)
  
  const clusterCounts = clusters.value.cluster_counts || []
  
  // 检查是否有数据
  if (clusterCounts.length === 0) {
    const option = {
      title: {
        text: '聚类分布',
        subtext: '暂无数据'
      },
      series: [{
        type: 'pie',
        data: []
      }],
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    clusterDistributionChartInstance.setOption(option)
    return
  }
  
  const option = {
    title: {
      text: '聚类分布'
    },
    tooltip: {
      trigger: 'item'
    },
    series: [{
      type: 'pie',
      radius: '50%',
      data: clusterCounts.map(item => ({
        value: item.count,
        name: `聚类 ${item.cluster_id}`
      })),
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowOffsetX: 0,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  }
  
  clusterDistributionChartInstance.setOption(option)
}

// 绘制聚类疾病分布热力图
const drawClusterDiseasesChart = () => {
  if (!clusterDiseasesChart.value) return

  // 更可靠的DOM元素检查
  const container = clusterDiseasesChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawClusterDiseasesChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (clusterDiseasesChartInstance) {
    if (typeof clusterDiseasesChartInstance.isDisposed === 'function' && !clusterDiseasesChartInstance.isDisposed()) {
      clusterDiseasesChartInstance.dispose()
    } else if (typeof clusterDiseasesChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      clusterDiseasesChartInstance.dispose()
    }
  }

  clusterDiseasesChartInstance = echarts.init(container)
  
  // 使用ECharts数据而不是图片
  const diseaseDistribution = echartsData.value.disease_distribution || {}
  const clusterIds = Object.keys(diseaseDistribution)
  
  // 检查是否有数据
  if (clusterIds.length === 0) {
    const option = {
      title: {
        text: '各聚类的主要疾病分布',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'category',
        data: []
      },
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    clusterDiseasesChartInstance.setOption(option)
    return
  }
  
  // 提取疾病名称作为x轴
  const diseases = Object.keys(diseaseDistribution[clusterIds[0]] || {})
  
  // 构造热力图数据
  const heatmapData = []
  clusterIds.forEach((clusterId, i) => {
    diseases.forEach((disease, j) => {
      const value = diseaseDistribution[clusterId][disease] || 0
      heatmapData.push([j, i, value])
    })
  })
  
  const option = {
    title: {
      text: '各聚类的主要疾病分布'
    },
    tooltip: {
      position: 'top'
    },
    xAxis: {
      type: 'category',
      data: diseases
    },
    yAxis: {
      type: 'category',
      data: clusterIds.map(id => `聚类 ${id}`)
    },
    visualMap: {
      min: 0,
      max: 1,
      calculable: true,
      orient: 'horizontal',
      left: 'center',
      bottom: '0%'
    },
    series: [{
      name: '疾病患病率',
      type: 'heatmap',
      data: heatmapData,
      label: {
        show: true,
        formatter: (params) => {
          return params.value[2].toFixed(3)
        }
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  }
  
  clusterDiseasesChartInstance.setOption(option)
}

// 绘制聚类省份关系图
const drawClusterProvinceChart = () => {
  if (!clusterProvinceChart.value) return

  // 更可靠的DOM元素检查
  const container = clusterProvinceChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawClusterProvinceChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (clusterProvinceChartInstance) {
    if (typeof clusterProvinceChartInstance.isDisposed === 'function' && !clusterProvinceChartInstance.isDisposed()) {
      clusterProvinceChartInstance.dispose()
    } else if (typeof clusterProvinceChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      clusterProvinceChartInstance.dispose()
    }
  }

  clusterProvinceChartInstance = echarts.init(container)
  
  // 使用ECharts数据而不是图片
  const provinceDistribution = echartsData.value.province_distribution || {}
  const clusterIds = Object.keys(provinceDistribution)
  
  // 检查是否有数据
  if (clusterIds.length === 0) {
    const option = {
      title: {
        text: '聚类与省份分布关系',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'category',
        data: []
      },
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    clusterProvinceChartInstance.setOption(option)
    return
  }
  
  // 提取省份名称作为x轴
  const provinces = Object.keys(provinceDistribution[clusterIds[0]] || {})
  
  // 构造热力图数据
  const heatmapData = []
  clusterIds.forEach((clusterId, i) => {
    provinces.forEach((province, j) => {
      const count = provinceDistribution[clusterId][province] || 0
      heatmapData.push([j, i, count])
    })
  })
  
  const option = {
    title: {
      text: '聚类与省份分布关系'
    },
    tooltip: {
      position: 'top'
    },
    xAxis: {
      type: 'category',
      data: provinces
    },
    yAxis: {
      type: 'category',
      data: clusterIds.map(id => `聚类 ${id}`)
    },
    visualMap: {
      min: 0,
      max: Math.max(...heatmapData.map(item => item[2])),
      calculable: true,
      orient: 'horizontal',
      left: 'center',
      bottom: '0%'
    },
    series: [{
      name: '省份分布',
      type: 'heatmap',
      data: heatmapData,
      label: {
        show: true,
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  }
  
  clusterProvinceChartInstance.setOption(option)
}

// 绘制聚类性别关系图
const drawClusterGenderChart = () => {
  if (!clusterGenderChart.value) return

  // 更可靠的DOM元素检查
  const container = clusterGenderChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawClusterGenderChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (clusterGenderChartInstance) {
    if (typeof clusterGenderChartInstance.isDisposed === 'function' && !clusterGenderChartInstance.isDisposed()) {
      clusterGenderChartInstance.dispose()
    } else if (typeof clusterGenderChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      clusterGenderChartInstance.dispose()
    }
  }

  clusterGenderChartInstance = echarts.init(container)
  
  // 使用ECharts数据而不是图片
  const genderDistribution = echartsData.value.gender_distribution || {}
  const clusterIds = Object.keys(genderDistribution)
  
  // 检查是否有数据
  if (clusterIds.length === 0) {
    const option = {
      title: {
        text: '聚类与性别分布关系',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'category',
        data: []
      },
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    clusterGenderChartInstance.setOption(option)
    return
  }
  
  // 提取性别作为x轴
  const genders = Object.keys(genderDistribution[clusterIds[0]] || {})
  
  // 构造热力图数据
  const heatmapData = []
  clusterIds.forEach((clusterId, i) => {
    genders.forEach((gender, j) => {
      const count = genderDistribution[clusterId][gender] || 0
      heatmapData.push([j, i, count])
    })
  })
  
  const option = {
    title: {
      text: '聚类与性别分布关系'
    },
    tooltip: {
      position: 'top'
    },
    xAxis: {
      type: 'category',
      data: genders
    },
    yAxis: {
      type: 'category',
      data: clusterIds.map(id => `聚类 ${id}`)
    },
    visualMap: {
      min: 0,
      max: Math.max(...heatmapData.map(item => item[2])),
      calculable: true,
      orient: 'horizontal',
      left: 'center',
      bottom: '0%'
    },
    series: [{
      name: '性别分布',
      type: 'heatmap',
      data: heatmapData,
      label: {
        show: true,
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  }
  
  clusterGenderChartInstance.setOption(option)
}

// 绘制聚类年龄关系图
const drawClusterAgeChart = () => {
  if (!clusterAgeChart.value) return

  // 更可靠的DOM元素检查
  const container = clusterAgeChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawClusterAgeChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (clusterAgeChartInstance) {
    if (typeof clusterAgeChartInstance.isDisposed === 'function' && !clusterAgeChartInstance.isDisposed()) {
      clusterAgeChartInstance.dispose()
    } else if (typeof clusterAgeChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      clusterAgeChartInstance.dispose()
    }
  }

  clusterAgeChartInstance = echarts.init(container)
  
  // 使用ECharts数据而不是图片
  const ageDistribution = echartsData.value.age_distribution || []
  
  // 检查是否有数据
  if (ageDistribution.length === 0) {
    const option = {
      title: {
        text: '聚类与年龄分布关系',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'category',
        data: []
      },
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    clusterAgeChartInstance.setOption(option)
    return
  }
  
  // 提取年龄段作为x轴
  const ageGroups = Object.keys(ageDistribution[0]?.age_distribution || {})
  
  // 构造热力图数据
  const heatmapData = []
  ageDistribution.forEach((clusterData, i) => {
    const clusterId = clusterData.cluster_id
    ageGroups.forEach((ageGroup, j) => {
      const count = clusterData.age_distribution[ageGroup] || 0
      heatmapData.push([j, i, count])
    })
  })
  
  const option = {
    title: {
      text: '聚类与年龄分布关系'
    },
    tooltip: {
      position: 'top'
    },
    xAxis: {
      type: 'category',
      data: ageGroups
    },
    yAxis: {
      type: 'category',
      data: ageDistribution.map(item => `聚类 ${item.cluster_id}`)
    },
    visualMap: {
      min: 0,
      max: Math.max(...heatmapData.map(item => item[2])),
      calculable: true,
      orient: 'horizontal',
      left: 'center',
      bottom: '0%'
    },
    series: [{
      name: '年龄分布',
      type: 'heatmap',
      data: heatmapData,
      label: {
        show: true,

      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  }
  
  clusterAgeChartInstance.setOption(option)
}

// 绘制K值选择图
const drawKSelectionChart = () => {
  if (!kSelectionChart.value) return

  // 更可靠的DOM元素检查
  const container = kSelectionChart.value
  if (!container || !container.offsetWidth || !container.offsetHeight) {
    // 如果容器不可见，等待一段时间后重试
    setTimeout(() => {
      if (container && container.offsetWidth && container.offsetHeight) {
        drawKSelectionChart()
      }
    }, 200)
    return
  }

  // 在初始化新实例前，确保清理已存在的实例
  if (kSelectionChartInstance) {
    if (typeof kSelectionChartInstance.isDisposed === 'function' && !kSelectionChartInstance.isDisposed()) {
      kSelectionChartInstance.dispose()
    } else if (typeof kSelectionChartInstance.isDisposed !== 'function') {
      // 对于可能没有isDisposed方法的旧版本ECharts
      kSelectionChartInstance.dispose()
    }
  }

  kSelectionChartInstance = echarts.init(container)
  
  const kSelection = summary.value.k_selection || {}
  const kRange = kSelection.k_range || [2, 6]
  const scores = kSelection.silhouette_scores || {}
  const kValues = []
  const scoreValues = []
  
  for (let k = kRange[0]; k <= kRange[1]; k++) {
    kValues.push(k)
    scoreValues.push(scores[k] || 0)
  }
  
  // 检查是否有数据
  if (kValues.length === 0) {
    const option = {
      title: {
        text: '最佳K值选择',
        subtext: '暂无数据'
      },
      xAxis: {
        type: 'category',
        data: []
      },
      yAxis: {
        type: 'value',
        name: '轮廓系数'
      },
      series: [{
        data: [],
        type: 'line'
      }],
      graphic: {
        type: 'text',
        key: 'no-data',
        style: {
          text: '暂无数据',
          fontSize: 20,
          textAlign: 'center',
          fill: '#999'
        },
        left: 'center',
        top: 'middle'
      }
    }
    kSelectionChartInstance.setOption(option)
    return
  }
  
  const option = {
    title: {
      text: '最佳K值选择'
    },
    tooltip: {
      trigger: 'axis'
    },
    xAxis: {
      type: 'category',
      data: kValues
    },
    yAxis: {
      type: 'value',
      name: '轮廓系数'
    },
    series: [{
      data: scoreValues,
      type: 'line',
      smooth: true,
      markPoint: {
        data: [
          { type: 'max', name: '最大值' }
        ]
      }
    }]
  }
  
  kSelectionChartInstance.setOption(option)
}

// 获取可视化图片URL
const getVisualizationUrl = (name) => {
  return AnalyzerService.getVisualizationUrl(name)
}

// 获取可视化标题
const getVisualizationTitle = (name) => {
  const titles = {
    'province_distribution': '省份分布',
    'gender_distribution': '性别分布',
    'disease_distribution': '疾病分布',
    'cluster_distribution': '聚类分布',
    'cluster_diseases': '聚类疾病分布',
    'cluster_province': '聚类省份关系',
    'cluster_gender': '聚类性别关系',
    'cluster_age': '聚类年龄关系',
    'optimal_k_selection': '最佳K值选择'
  }
  return titles[name] || name
}

// 处理Tab切换事件
const handleTabChange = (tabName) => {
  activeTab.value = tabName
  // Tab切换后延迟重绘图表
  setTimeout(() => {
    redrawChartsForActiveTab(tabName)
  }, 100)
}

// 根据当前激活的Tab重绘对应的图表
const redrawChartsForActiveTab = (tabName) => {
  nextTick(() => {
    switch (tabName) {
      case 'overview':
        drawProvinceChart()
        drawGenderChart()
        drawDiseaseChart()
        break
      case 'clustering':
        drawClusterDistributionChart()
        drawClusterDiseasesChart()
        drawClusterProvinceChart()
        drawClusterGenderChart()
        drawClusterAgeChart()
        break
      case 'visualizations':
        drawKSelectionChart()
        break
    }
  })
}

// 防抖函数
const debounce = (func, wait) => {
  let timeout
  return function executedFunction(...args) {
    const later = () => {
      clearTimeout(timeout)
      func(...args)
    }
    clearTimeout(timeout)
    timeout = setTimeout(later, wait)
  }
}

// 节流函数
const throttle = (func, limit) => {
  let inThrottle
  return function() {
    const args = arguments
    const context = this
    if (!inThrottle) {
      func.apply(context, args)
      inThrottle = true
      setTimeout(() => inThrottle = false, limit)
    }
  }
}

// 窗口大小变化时重置图表大小（使用防抖和节流结合）
const resizeCharts = debounce(() => {
  // 只重绘当前可见的图表以提高性能
  const activeTabName = activeTab.value
  
  // 添加对图表实例是否已被销毁的检查
  const isChartDisposed = (chartInstance) => {
    return chartInstance && (typeof chartInstance.isDisposed === 'function') && chartInstance.isDisposed()
  }
  
  switch (activeTabName) {
    case 'overview':
      if (provinceChartInstance && !isChartDisposed(provinceChartInstance)) provinceChartInstance.resize()
      if (genderChartInstance && !isChartDisposed(genderChartInstance)) genderChartInstance.resize()
      if (diseaseChartInstance && !isChartDisposed(diseaseChartInstance)) diseaseChartInstance.resize()
      break
    case 'clustering':
      if (clusterDistributionChartInstance && !isChartDisposed(clusterDistributionChartInstance)) clusterDistributionChartInstance.resize()
      if (clusterDiseasesChartInstance && !isChartDisposed(clusterDiseasesChartInstance)) clusterDiseasesChartInstance.resize()
      if (clusterProvinceChartInstance && !isChartDisposed(clusterProvinceChartInstance)) clusterProvinceChartInstance.resize()
      if (clusterGenderChartInstance && !isChartDisposed(clusterGenderChartInstance)) clusterGenderChartInstance.resize()
      if (clusterAgeChartInstance && !isChartDisposed(clusterAgeChartInstance)) clusterAgeChartInstance.resize()
      break
    case 'visualizations':
      if (kSelectionChartInstance && !isChartDisposed(kSelectionChartInstance)) kSelectionChartInstance.resize()
      break
    default:
      // 如果需要重绘所有图表
      if (provinceChartInstance && !isChartDisposed(provinceChartInstance)) provinceChartInstance.resize()
      if (genderChartInstance && !isChartDisposed(genderChartInstance)) genderChartInstance.resize()
      if (diseaseChartInstance && !isChartDisposed(diseaseChartInstance)) diseaseChartInstance.resize()
      if (clusterDistributionChartInstance && !isChartDisposed(clusterDistributionChartInstance)) clusterDistributionChartInstance.resize()
      if (clusterDiseasesChartInstance && !isChartDisposed(clusterDiseasesChartInstance)) clusterDiseasesChartInstance.resize()
      if (clusterProvinceChartInstance && !isChartDisposed(clusterProvinceChartInstance)) clusterProvinceChartInstance.resize()
      if (clusterGenderChartInstance && !isChartDisposed(clusterGenderChartInstance)) clusterGenderChartInstance.resize()
      if (clusterAgeChartInstance && !isChartDisposed(clusterAgeChartInstance)) clusterAgeChartInstance.resize()
      if (kSelectionChartInstance && !isChartDisposed(kSelectionChartInstance)) kSelectionChartInstance.resize()
  }
}, 500) // 增加防抖时间到500ms

// 页面加载时获取数据
onMounted(() => {
  console.log('页面加载，开始获取分析数据...')
  fetchAnalysisData()
  // 添加窗口大小变化监听器，使用节流进一步优化性能
  window.addEventListener('resize', throttle(resizeCharts, 200))
})

// 页面卸载前清理事件监听器
onBeforeUnmount(() => {
  window.removeEventListener('resize', throttle(resizeCharts, 200))
  // 清理所有图表实例
  const disposeChart = (chartInstance) => {
    if (chartInstance) {
      try {
        if (typeof chartInstance.isDisposed === 'function') {
          if (!chartInstance.isDisposed()) {
            chartInstance.dispose()
          }
        } else {
          chartInstance.dispose()
        }
      } catch (e) {
        console.warn('清理图表实例时出错:', e)
      }
    }
  }
  
  disposeChart(provinceChartInstance)
  disposeChart(genderChartInstance)
  disposeChart(diseaseChartInstance)
  disposeChart(clusterDistributionChartInstance)
  disposeChart(clusterDiseasesChartInstance)
  disposeChart(clusterProvinceChartInstance)
  disposeChart(clusterGenderChartInstance)
  disposeChart(clusterAgeChartInstance)
  disposeChart(kSelectionChartInstance)
  
  // 清空引用
  provinceChartInstance = null
  genderChartInstance = null
  diseaseChartInstance = null
  clusterDistributionChartInstance = null
  clusterDiseasesChartInstance = null
  clusterProvinceChartInstance = null
  clusterGenderChartInstance = null
  clusterAgeChartInstance = null
  kSelectionChartInstance = null
})

</script>

<style scoped>
.app-container {
  padding: 20px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.analysis-form {
  margin-top: 20px;
}

.analysis-status {
  margin-top: 20px;
}

.status-content p {
  margin: 10px 0;
}

.current-step {
  font-weight: bold;
  color: #409EFF;
}

.stat-card {
  height: 120px;
}

.stat-content {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  height: 100%;
}

.stat-title {
  font-size: 16px;
  color: #666;
  margin-bottom: 10px;
}

.stat-value {
  font-size: 24px;
  font-weight: bold;
  color: #409EFF;
}

.chart-container {
  width: 100%;
  min-height: 400px; /* 添加最小高度确保容器有尺寸 */
  height: 400px;
}

.image-container {
  text-align: center;
}

.visualization-image {
  max-width: 100%;
  height: auto;
  border: 1px solid #eee;
  border-radius: 4px;
}

.analysis-tabs {
  margin-top: 20px;
}

.recommendation-item {
  margin-bottom: 8px;
  display: flex;
  align-items: flex-start;
}

.recommendation-item:last-child {
  margin-bottom: 0;
}

.recommendation-text {
  margin-left: 8px;
  flex: 1;
}
</style>