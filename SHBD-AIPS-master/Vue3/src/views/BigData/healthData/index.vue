<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="年龄段" prop="ageGroup">
        <el-select v-model="queryParams.ageGroup" placeholder="请选择年龄段" clearable>
          <el-option
            v-for="dict in age_group"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="性别" prop="gender">
        <el-select v-model="queryParams.gender" placeholder="请选择性别" clearable>
          <el-option
            v-for="dict in sys_user_sex"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="病史摘要" prop="medicalHistory">
        <el-input
          v-model="queryParams.medicalHistory"
          placeholder="请输入病史摘要"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="省份" prop="province">
        <el-select v-model="queryParams.province" placeholder="请选择省份" clearable>
          <el-option
            v-for="dict in province"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="基本信息" prop="basicInfo">
        <el-input
          v-model="queryParams.basicInfo"
          placeholder="请输入基本信息摘要"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['system:healthData:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['system:healthData:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['system:healthData:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['system:healthData:export']"
        >导出</el-button>
      </el-col>
        <el-col :span="1.5">
          <el-button
            type="info"
            plain
            icon="Document"
            @click="exportToPDF"
            v-hasPermi="['system:healthData:export']"
          >导出PDF</el-button>
        </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="healthDataList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="主键ID" align="center" prop="id" />
      <el-table-column label="年龄段" align="center" prop="ageGroup">
        <template #default="scope">
          <dict-tag :options="age_group" :value="scope.row.ageGroup"/>
        </template>
      </el-table-column>
      <el-table-column label="性别" align="center" prop="gender">
        <template #default="scope">
          <dict-tag :options="sys_user_sex" :value="scope.row.gender"/>
        </template>
      </el-table-column>
      <el-table-column label="病史摘要" align="center" prop="medicalHistory" />
      <el-table-column label="省份" align="center" prop="province">
        <template #default="scope">
          <dict-tag :options="province" :value="scope.row.province"/>
        </template>
      </el-table-column>
      <el-table-column label="基本信息摘要" align="center" prop="basicInfo" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['system:healthData:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['system:healthData:remove']">删除</el-button>
       
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
      v-show="total>0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 可视化图表区域 -->
    <el-row :gutter="20" class="mt20">
      <el-col :span="12">
        <el-card>
          <template #header>
            <div class="chart-header">
              <span>性别分布</span>

              <!-- 选择图表类型 -->
              <el-select v-model="genderChartType" @change="renderGenderChart" size="small" style="width: 120px;">
                <el-option
                  v-for="item in chartTypes"
                  :key="item.value"
                  :label="item.label"
                  :value="item.value"
                />
              </el-select>

              <!-- 导出按钮操作 -->
              <el-button-group>
                <el-button size="small" @click="exportChart('png')" title="导出PNG">
                  <el-icon><Picture /></el-icon>
                </el-button>
                <el-button size="small" @click="exportChart('jpeg')" title="导出JPEG">
                  <el-icon><Camera /></el-icon>
                </el-button>
                <el-button size="small" @click="exportChart('svg')" title="导出SVG">
                  <el-icon><Opportunity /></el-icon>
                </el-button>
              </el-button-group>
            </div>
          </template>
          <div id="genderChart" style="height: 300px;"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header>
            <div class="chart-header">
              <span>年龄段分布</span>
              <!-- 选择图表类型 -->
              <el-select v-model="ageChartType" @change="renderAgeChart" size="small" style="width: 120px;">
                <el-option
                  v-for="item in chartTypes"
                  :key="item.value"
                  :label="item.label"
                  :value="item.value"
                />
              </el-select>
              <!-- 导出按钮操作 -->
              <el-button-group>
                <el-button size="small" @click="exportChart('png', 'age')" title="导出PNG">
                  <el-icon><Picture /></el-icon>
                </el-button>
                <el-button size="small" @click="exportChart('jpeg', 'age')" title="导出JPEG">
                  <el-icon><Camera /></el-icon>
                </el-button>
                <el-button size="small" @click="exportChart('svg', 'age')" title="导出SVG">
                  <el-icon><Opportunity /></el-icon>
                </el-button>
              </el-button-group>
            </div>
          </template>
          <div id="ageChart" style="height: 300px;"></div>
        </el-card>
      </el-col>
    </el-row>
    <el-row :gutter="20" class="mt20">
      <el-col :span="24">
        <el-card>
          <template #header>
            <div class="chart-header">
              <span>各省份健康数据分布</span>
              <!-- 选择图表类型 -->
              <el-select v-model="provinceChartType" @change="renderProvinceChart" size="small" style="width: 120px;">
                <el-option
                  v-for="item in mapChartTypes"
                  :key="item.value"
                  :label="item.label"
                  :value="item.value"
                />
              </el-select>
              <!-- 导出按钮操作 -->
              <el-button-group>
                <el-button size="small" @click="exportChart('png', 'province')" title="导出PNG">
                  <el-icon><Picture /></el-icon>
                </el-button>
                <el-button size="small" @click="exportChart('jpeg', 'province')" title="导出JPEG">
                  <el-icon><Camera /></el-icon>
                </el-button>
                <el-button size="small" @click="exportChart('svg', 'province')" title="导出SVG">
                  <el-icon><Opportunity /></el-icon>
                </el-button>
              </el-button-group>
            </div>
          </template>
          <div id="provinceChart" style="height: 650px;width: 100%;"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 添加或修改健康数据对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="healthDataRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="年龄段" prop="ageGroup">
          <el-select v-model="form.ageGroup" placeholder="请选择年龄段">
            <el-option
              v-for="dict in age_group"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="性别" prop="gender">
          <el-select v-model="form.gender" placeholder="请选择性别">
            <el-option
              v-for="dict in sys_user_sex"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="病史摘要" prop="medicalHistory">
          <el-input v-model="form.medicalHistory" placeholder="请输入病史摘要" />
        </el-form-item>
        <el-form-item label="省份" prop="province">
          <el-select v-model="form.province" placeholder="请选择省份">
            <el-option
              v-for="dict in province"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="基本信息摘要" prop="basicInfo">
          <el-input v-model="form.basicInfo" placeholder="请输入基本信息摘要" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="HealthData">
import { listHealthData, getHealthData, delHealthData, addHealthData, updateHealthData } from "@/api/system/healthData"
// PDF导出功能
import html2canvas from 'html2canvas'

// PDF中文字体乱码解决
import { PDFDocument, rgb } from 'pdf-lib'
import fontkit from '@pdf-lib/fontkit'

import * as echarts from 'echarts'
// 引入官方提供的中国地图JSON数据
import chinaJson from '@/assets/maps/china.json'
echarts.registerMap('china', chinaJson)

const { proxy } = getCurrentInstance()
const { province, age_group, sys_user_sex } = proxy.useDict('province', 'age_group', 'sys_user_sex')

// 数据定义
const healthDataList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")

// 图表类型选择
const chartTypes = ref([
  { value: 'pie', label: '饼图' },
  { value: 'bar', label: '柱状图' },
  { value: 'line', label: '折线图' },
  { value: 'radar', label: '雷达图' }
])

const mapChartTypes = ref([
  { value: 'map', label: '地图' },
  { value: 'bar', label: '柱状图' },
  { value: 'pie', label: '饼图' }
])

const genderChartType = ref('pie')
const ageChartType = ref('bar')
const provinceChartType = ref('map')

// ECharts实例
let genderChart = null
let ageChart = null
let provinceChart = null

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    ageGroup: null,
    gender: null,
    medicalHistory: null,
    province: null,
    basicInfo: null,
  },
  rules: {
    ageGroup: [
      { required: true, message: "年龄段不能为空", trigger: "change" }
    ],
    gender: [
      { required: true, message: "性别不能为空", trigger: "change" }
    ],
    medicalHistory: [
      { required: true, message: "病史摘要不能为空", trigger: "blur" }
    ],
    province: [
      { required: true, message: "省份不能为空", trigger: "change" }
    ],
  }
})

// 用于图表的所有数据
const allHealthDataList = ref([])

const { queryParams, form, rules } = toRefs(data)

/** 查询健康数据列表 */
function getList() {
  loading.value = true
  listHealthData(queryParams.value).then(response => {
    healthDataList.value = response.rows
    total.value = response.total
    loading.value = false
    // 渲染图表
    getAllHealthDataForChart()
  })
}

// 获取所有用于图表的数据
function getAllHealthDataForChart() {
  const params = {
    ...queryParams.value,
    pageNum: 1,
    pageSize: total.value || 1000 // 如果total为0，使用1000作为默认值
  }
  
  // 如果有大量数据，我们限制获取的数量以避免性能问题
  if (params.pageSize > 5000) {
    params.pageSize = 5000
  }
  
  listHealthData(params).then(response => {
    allHealthDataList.value = response.rows
    renderCharts()
  }).catch(() => {
    // 如果获取所有数据失败，使用当前页数据
    allHealthDataList.value = healthDataList.value
    renderCharts()
  })
}

// 取消按钮
function cancel() {
  open.value = false
  reset()
}

// 表单重置
function reset() {
  form.value = {
    id: null,
    ageGroup: null,
    gender: null,
    medicalHistory: null,
    province: null,
    basicInfo: null,
    createTime: null
  }
  proxy.resetForm("healthDataRef")
}

/** 初始化图表 */
function initCharts() {
  // 先销毁旧实例
  if (genderChart) {
    genderChart.dispose()
  }
  if (ageChart) {
    ageChart.dispose()
  }
  if (provinceChart) {
    provinceChart.dispose()
  }
  
  // 创建新实例（确保DOM已存在）
  nextTick(() => {
    genderChart = echarts.init(document.getElementById('genderChart'))
    ageChart = echarts.init(document.getElementById('ageChart'))
    provinceChart = echarts.init(document.getElementById('provinceChart'))
    renderCharts() // 立即渲染
  })

  // 窗口大小变化时重新调整图表大小
  window.addEventListener('resize', function() {
    genderChart && genderChart.resize()
    ageChart && ageChart.resize()
    provinceChart && provinceChart.resize()
  })
}

/** 渲染所有图表 */
function renderCharts() {
  renderGenderChart()
  renderAgeChart()
  renderProvinceChart()
}

/** 渲染性别分布图表 */
function renderGenderChart() {
  // 清除之前图表
  genderChart.clear()

  const maleCount = allHealthDataList.value.filter(item => item.gender === '0').length
  const femaleCount = allHealthDataList.value.filter(item => item.gender === '1').length
  
  const data = [
    { value: maleCount, name: '男' },
    { value: femaleCount, name: '女' }
  ]
  
  let option = {}
  
  switch(genderChartType.value) {
    case 'pie':
      option = getPieOption('性别分布', data)
      break
    case 'bar':
      option = getBarOption('性别分布', ['男', '女'], data)
      break
    case 'line':
      option = getLineOption('性别分布', ['男', '女'], data)
      break
    case 'radar':
      option = getRadarOption('性别分布', ['男', '女'], data)
      break
    default:
      option = getPieOption('性别分布', data)
  }
  
  // 使用 notMerge: true 防止配置合并
  genderChart.setOption(option, { notMerge: true })
}

/** 渲染年龄段分布图表 */
function renderAgeChart() {
  // 清除之前图表
  ageChart.clear()

  const ageGroups = age_group.value.map(item => item.label)
  const ageData = age_group.value.map(group => {
    return {
      name: group.label,
      value: allHealthDataList.value.filter(item => item.ageGroup === group.value).length
    }
  })
  
  let option = {}
  
  switch(ageChartType.value) {
    case 'pie':
      option = getPieOption('年龄段分布', ageData)
      break
    case 'bar':
      option = getBarOption('年龄段分布', ageGroups, ageData)
      break
    case 'line':
      option = getLineOption('年龄段分布', ageGroups, ageData)
      break
    case 'radar':
      option = getRadarOption('年龄段分布', ageGroups, ageData)
      break
    default:
      option = getBarOption('年龄段分布', ageGroups, ageData)
  }
  
  // 使用 notMerge: true 防止配置合并
  ageChart.setOption(option, { notMerge: true })
}

/** 渲染省份分布图表 */
function renderProvinceChart() {
  // 清除之前图表
  provinceChart.clear()

  const provinceMap = {}
  allHealthDataList.value.forEach(item => {
    if (item.province) {
      const provinceName = province.value.find(p => p.value === item.province)?.label || item.province
      provinceMap[provinceName] = (provinceMap[provinceName] || 0) + 1
    }
  })
  
  const data = Object.keys(provinceMap).map(name => {
    return { name, value: provinceMap[name] }
  })
  
  let option = {}
  
  switch(provinceChartType.value) {
    case 'map':
      option = getMapOption('各省份健康数据分布', data)
      break
    case 'bar':
      // 按数量排序，只显示前10个省份
      const sortedData = [...data].sort((a, b) => b.value - a.value).slice(0, 10)
      option = getBarOption('各省份健康数据分布(TOP10)', 
        sortedData.map(item => item.name), 
        sortedData)
      break
    case 'pie':
      // 按数量排序，只显示前8个省份，其他归为"其他"
      const pieData = [...data].sort((a, b) => b.value - a.value)
      const top8 = pieData.slice(0, 8)
      const others = pieData.slice(8).reduce((sum, item) => sum + item.value, 0)
      if (others > 0) {
        top8.push({ name: '其他', value: others })
      }
      option = getPieOption('各省份健康数据分布', top8)
      break
    default:
      option = getMapOption('各省份健康数据分布', data)
  }
   
  // 使用 notMerge: true 防止配置合并
  provinceChart.setOption(option, { notMerge: true })
}

/** 获取饼图配置 */
function getPieOption(titleText, data) {
  return {
    title: {
      text: titleText,
      left: 'center'
    },
    tooltip: {
      trigger: 'item',
      formatter: '{a} <br/>{b}: {c} ({d}%)'
    },
    legend: {
      orient: 'vertical',
      left: 'left',
      data: data.map(item => item.name)
    },
    series: [
      {
        name: titleText,
        type: 'pie',
        radius: ['50%', '70%'],
        avoidLabelOverlap: false,
        itemStyle: {
          borderRadius: 10,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: false,
          position: 'center'
        },
        emphasis: {
          label: {
            show: true,
            fontSize: '18',
            fontWeight: 'bold'
          }
        },
        labelLine: {
          show: false
        },
        data: data
      }
    ]
  }
}

/** 获取柱状图配置 */
function getBarOption(titleText, categories, data) {
  return {
    title: {
      text: titleText,
      left: 'center'
    },
    tooltip: {
      trigger: 'axis',
      axisPointer: {
        type: 'shadow'
      }
    },
    xAxis: {
      type: 'category',
      data: categories,
      axisLabel: {
        interval: 0,
        rotate: categories.length > 5 ? 30 : 0
      }
    },
    yAxis: {
      type: 'value'
    },
    series: [
      {
        name: '数量',
        type: 'bar',
        data: data.map(item => item.value),
        itemStyle: {
          color: function(params) {
            const colorList = ['#c23531','#2f4554','#61a0a8','#d48265','#91c7ae','#749f83','#ca8622','#bda29a','#6e7074','#546570']
            return colorList[params.dataIndex % colorList.length]
          }
        }
      }
    ]
  }
}

/** 获取折线图配置 */
function getLineOption(titleText, categories, data) {
  return {
    title: {
      text: titleText,
      left: 'center'
    },
    tooltip: {
      trigger: 'axis'
    },
    xAxis: {
      type: 'category',
      data: categories,
      axisLabel: {
        interval: 0,
        rotate: categories.length > 5 ? 30 : 0
      }
    },
    yAxis: {
      type: 'value'
    },
    series: [
      {
        name: '数量',
        type: 'line',
        data: data.map(item => item.value),
        itemStyle: {
          color: '#c23531'
        },
        smooth: true,
        symbol: 'circle',
        symbolSize: 8,
        lineStyle: {
          width: 3
        }
      }
    ]
  }
}

/** 获取雷达图配置 */
function getRadarOption(titleText, categories, data) {
  return {
    title: {
      text: titleText,
      left: 'center'
    },
    tooltip: {
      trigger: 'item'
    },
    radar: {
      indicator: categories.map(name => ({ name, max: Math.max(...data.map(item => item.value)) + 1 }))
    },
    series: [
      {
        name: '数量',
        type: 'radar',
        data: [{
          value: data.map(item => item.value),
          name: '数量'
        }],
        areaStyle: {
          opacity: 0.3
        }
      }
    ]
  }
}

/** 获取地图配置 */
function getMapOption(titleText, data) {
  return {
    title: {
      text: titleText,
      left: 'center'
    },
    tooltip: {
      trigger: 'item'
    },
    visualMap: {
      min: 0,
      max: Math.max(...data.map(item => item.value), 10),
      text: ['高', '低'],
      realtime: false,
      calculable: true,
      inRange: {
        color: ['#e0f3f8', '#abd9e9', '#74add1', '#4575b4', '#313695']
      }
    },
    series: [
      {
        name: '健康数据数量',
        type: 'map',
        map: 'china',
        emphasis: {
          label: {
            show: true
          }
        },
        data: data
      }
    ]
  }
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef")
  handleQuery()
}

// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.id)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加健康数据"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _id = row.id || ids.value
  getHealthData(_id).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改健康数据"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["healthDataRef"].validate(valid => {
    if (valid) {
      if (form.value.id != null) {
        updateHealthData(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addHealthData(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功")
          open.value = false
          getList()
        })
      }
    }
  })
}

/** 删除按钮操作 */
function handleDelete(row) {
  const _ids = row.id || ids.value
  proxy.$modal.confirm('是否确认删除健康数据编号为"' + _ids + '"的数据项？').then(function() {
    return delHealthData(_ids)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('system/healthData/export', {
    ...queryParams.value
  }, `healthData_${new Date().getTime()}.xlsx`)
}

onMounted(() => {
  getList()
  initCharts()
})

onBeforeUnmount(() => {
  // 组件销毁时清理图表实例
  if (genderChart) {
    genderChart.dispose()
  }
  if (ageChart) {
    ageChart.dispose()
  }
  if (provinceChart) {
    provinceChart.dispose()
  }
})
/** 导出图表为图片 */
function exportChart(type, chartName) {
  let chartInstance
  let fileName = '健康数据图表'
  
  // 确定要导出的图表实例
  switch(chartName) {
    case 'gender':
      chartInstance = genderChart
      fileName = '性别分布_' + fileName
      break
    case 'age':
      chartInstance = ageChart
      fileName = '年龄段分布_' + fileName
      break
    case 'province':
      chartInstance = provinceChart
      fileName = '省份分布_' + fileName
      break
    default:
      chartInstance = genderChart
  }
  
  if (!chartInstance) {
    proxy.$modal.msgError('图表未初始化，无法导出')
    return
  }
  
  // 获取图表数据URL
  const url = chartInstance.getDataURL({
    type: type,
    pixelRatio: 2, // 提高导出图片质量
    backgroundColor: '#fff' // 设置背景为白色
  })
  
  // 创建下载链接
  const link = document.createElement('a')
  link.href = url
  link.download = `${fileName}_${new Date().getTime()}.${type}`
  document.body.appendChild(link)
  link.click()
  document.body.removeChild(link)
  
  proxy.$modal.msgSuccess('图表导出成功')
}

/** 导出所有图表为PDF */
async function exportToPDF() {
  // 显示加载提示
  const loading = proxy.$loading({
    lock: true,
    text: '正在生成PDF，请稍候...',
    spinner: 'el-icon-loading',
    background: 'rgba(0, 0, 0, 0.7)'
  })
  
  try {
    // 获取当前时间作为文件名
    const fileName = `健康数据统计_${new Date().getTime()}.pdf`
    
    // 创建PDF实例 (A4纸大小)
    const pdfDoc = await PDFDocument.create()
    
    // 注册字体插件
    pdfDoc.registerFontkit(fontkit)
    
    // 加载中文字体 (这里使用内置的简化字体，实际项目中应该使用自己的字体文件)
    // 注意：这里使用的是内置的示例字体，实际项目中应该替换为你的中文字体文件
    const fontBytes = await fetch('/fonts/simhei.ttf').then(res => res.arrayBuffer())
    const customFont = await pdfDoc.embedFont(fontBytes)
    
    // 添加一页
    let page = pdfDoc.addPage([595, 842]) // A4尺寸(595x842 points)
    
    // 定义页面设置
    const { width, height } = page.getSize()
    const margin = 50 // 页边距
    
    let yPosition = height - margin // 初始Y位置
    
    // 添加标题
    page.drawText('健康数据统计分析报告', {
      x: margin,
      y: yPosition,
      size: 18,
      font: customFont,
      color: rgb(0, 0, 0),
    })
    yPosition -= 30
    
    // 添加生成时间
    page.drawText(`生成时间: ${new Date().toLocaleString()}`, {
      x: width - margin - 150,
      y: yPosition + 10,
      size: 10,
      font: customFont,
      color: rgb(0, 0, 0),
    })
    yPosition -= 20
    
    // 定义处理单个图表的函数
    const processChart = async (chartId, title) => {
      const chartElement = document.getElementById(chartId)
      if (!chartElement) return

      // 临时调整地图容器尺寸
      const isMap = chartId === 'provinceChart'
      const originalStyle = chartElement.getAttribute('style')
      
      if (isMap) {
        chartElement.style.height = '1000px' // 临时增大高度
        chartElement.style.width = '100%'
        // 强制重新渲染图表
        if (provinceChart) {
          provinceChart.resize()
        }
      }

      // 使用html2canvas捕获图表
      const canvas = await html2canvas(chartElement, {
        scale: 2, // 提高图像质量
        logging: false,
        useCORS: true,
        allowTaint: true
      })
      
      // 恢复原始样式
      if (isMap) {
        chartElement.setAttribute('style', originalStyle)
        if (provinceChart) {
          provinceChart.resize()
        }
      }

      // 将canvas转换为图像并嵌入PDF
      const imageBytes = await new Promise(resolve => {
        canvas.toBlob(blob => {
          const reader = new FileReader()
          reader.onload = () => resolve(reader.result)
          reader.readAsArrayBuffer(blob)
        }, 'image/png')
      })
      
      const image = await pdfDoc.embedPng(imageBytes)
      
      // 计算图表在PDF中的尺寸 (保持宽高比)
      const imgWidth = width - 2 * margin
      const imgHeight = (image.height * imgWidth) / image.width
      
      // 检查是否需要分页
      if (yPosition - imgHeight < margin) {
        const newPage = pdfDoc.addPage([595, 842])
        yPosition = height - margin
        page = newPage
      }
      
      // 添加图表标题
      page.drawText(title, {
        x: margin,
        y: yPosition,
        size: 14,
        font: customFont,
        color: rgb(0, 0, 0),
      })
      yPosition -= 20
      
      // 添加图表图像
      page.drawImage(image, {
        x: margin,
        y: yPosition - imgHeight,
        width: imgWidth,
        height: imgHeight,
      })
      yPosition -= imgHeight + 20
    }
    
    // 按顺序处理所有图表
    await processChart('genderChart', '1. 性别分布统计')
    await processChart('ageChart', '2. 年龄段分布统计')
    await processChart('provinceChart', '3. 各省份健康数据分布')
    
    // 保存PDF文件
    const pdfBytes = await pdfDoc.save()
    const blob = new Blob([pdfBytes], { type: 'application/pdf' })
    const link = document.createElement('a')
    link.href = URL.createObjectURL(blob)
    link.download = fileName
    link.click()
    
    loading.close()
    proxy.$modal.msgSuccess('PDF导出成功')
    
  } catch (error) {
    loading.close()
    console.error('PDF导出失败:', error)
    proxy.$modal.msgError('PDF导出失败: ' + error.message)
  }
}
</script>

<style scoped>
.app-container {
  padding: 20px;
}
.mt20 {
  margin-top: 20px;
}
.chart-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 10px;
}

.el-button-group {
  margin-left: 10px;
}

.el-button + .el-button {
  margin-left: 0;
}

/* 确保图表容器有明确的尺寸和背景 */
#genderChart, #ageChart, #provinceChart {
  width: 100% !important;
  height: 300px !important;
  background-color: white !important;
  margin-bottom: 20px;
  border: 1px solid #ebeef5; /* 添加边框 */
  border-radius: 4px; /* 圆角 */
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1); /* 阴影效果 */
}

/* 省份地图容器可能需要更高 */
#provinceChart {
  min-height: 650px;
  width: 100%;
  transition: all 0.3s;
}

/* PDF导出时临时样式 */
.pdf-exporting #provinceChart {
  height: 1000px !important;
}
</style>