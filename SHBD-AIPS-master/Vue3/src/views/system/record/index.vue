<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="患者姓名" prop="patientName">
        <el-input
          v-model="queryParams.patientName"
          placeholder="请输入患者姓名"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="医生姓名" prop="doctorName">
        <el-input
          v-model="queryParams.doctorName"
          placeholder="请输入医生姓名"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="科室名称" prop="deptName">
        <el-select v-model="queryParams.deptName" placeholder="请选择科室名称" clearable>
          <el-option
            v-for="dict in dept_name"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="就诊日期" style="width: 308px">
        <el-date-picker
          v-model="daterangeVisitDate"
          value-format="YYYY-MM-DD"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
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
          v-hasPermi="['system:record:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['system:record:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['system:record:remove']"
        >删除</el-button>
      </el-col>
      
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>
    <el-row :gutter="20" style="height: calc(100vh - 260px);" class="chat-container">
      <!-- 左侧病历列表区域 -->
      <el-col :span="chatVisible ? 16 : 24" style="height: 100%;">
  <div style="display: flex; flex-direction: column; height: 100%;">
    <el-table v-loading="loading" :data="recordList" @selection-change="handleSelectionChange" style="width: 100%; flex: 1;overflow: auto;">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="病历ID" align="center" prop="recordId" />
      <el-table-column label="患者姓名" align="center" prop="patientName" />
      <el-table-column label="医生姓名" align="center" prop="doctorName" />
      <el-table-column label="病历类型" align="center" prop="recordType">
        <template #default="scope">
          <dict-tag :options="record_type" :value="scope.row.recordType"/>
        </template>
      </el-table-column>
      <el-table-column label="就诊日期" align="center" prop="visitDate" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.visitDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="病历状态" align="center" prop="status">
        <template #default="scope">
          <dict-tag :options="record_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="访问级别" align="center" prop="accessLevel">
        <template #default="scope">
          <dict-tag :options="access_level" :value="scope.row.accessLevel"/>
        </template>
      </el-table-column>
      <el-table-column label="更新时间(自动更新)" align="center" prop="updatedTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.updatedTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button-group>
            <el-button
              link
              type="primary"
              icon="Edit"
              @click="handleUpdate(scope.row)"
              v-hasPermi="['system:record:edit']"
              style="margin-right: 5px;"
            >
              修改
            </el-button>
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['system:record:remove']"
              style="margin-right: 5px;"
            >
              删除
            </el-button>
            <el-button
              link
              type="primary"
              icon="View"
              @click="handleView(scope.row)"
              v-hasPermi="['system:record:view']"
            >
              查看
            </el-button>
            <el-button
              link
              type="primary"
              icon="Download"
              @click="handleExport(scope.row)"
              v-hasPermi="['system:record:view']"
            >
              导出
            </el-button>
            <el-button
              type="warning"
              icon="MagicStick"
              @click="openChat(scope.row)"
              v-hasPermi="['system:record:view']"
              class="ai-analysis-button"
            >
              AI分析
            </el-button>
          </el-button-group>
        </template>
      </el-table-column>
    </el-table>
  
  
  <div style="background-color: white; padding: 10px;">
    <pagination
      v-show="total>0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />
  </div>
  </div>
</el-col>
  <!-- 聊天窗口代码 -->
<el-col :span="8" v-if="chatVisible" style="height: 100%;">
  <div style="background-color: aliceblue; border-radius: 5px; padding: 10px; height: 100%; display: flex; flex-direction: column;">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
      <div style="font-weight: bold; font-size: 16px;">
        对患者 {{ currentRecord.patientName }} 的病情分析
      </div>
      <el-button 
        type="danger" 
        icon="Close" 
        circle 
        size="small" 
        @click="closeChat"
      ></el-button>
    </div>
    
    <div style="flex: 1; display: flex; flex-direction: column; overflow: hidden;">
      <!-- 聊天内容显示区域 - 现在占更多空间 -->
<div style="flex: 1; overflow: auto; border: 1px solid #e4e7ed; border-radius: 5px; padding: 10px; background: white; margin-bottom: 10px;">
  <el-timeline style="max-width: 100%">
    <el-timeline-item
      v-for="(activity, index) in chatActivities"
      :key="index"
      :color="activity.color"
      :timestamp="activity.timestamp"
    >
      <div 
        :style="{ color: activity.type === 'user' ? '#409eff' : '#67c23a' }"
        v-html="activity.content"
      >
      </div>
    </el-timeline-item>
  </el-timeline>
</div>
      
<!-- 预设问题*2 -->
<div style="margin-bottom: 10px;">
  <div 
    style="display: inline-block; background-color: #ecf5ff; color: #409eff; padding: 8px 15px; border-radius: 15px; cursor: pointer; font-size: 14px; margin-right: 10px;"
    @click="sendDefaultQuestion"
  >
    请帮我总结 {{ currentRecord.patientName }} 的病情
  </div>
  
  <div 
    style="display: inline-block; background-color: #fff0f5; color: #ff69b4; padding: 8px 15px; border-radius: 15px; cursor: pointer; font-size: 14px;"
    @click="sendPredictionQuestion"
  >
    请帮我预测 {{ currentRecord.patientName }} 的病情发展
  </div>
</div>
<!-- 聊天输入框-->
      <div id="chat" style="position: relative; margin-top: auto;">
        <el-input
          v-model="chatMessage"
          type="textarea"
          :rows="3"
          placeholder="请输入您的问题..."
          @keydown.enter="sendChatMessage"
        />
        <el-button 
          type="primary" 
          @click="sendChatMessage"
          style="position: absolute; right: 10px; bottom: 10px;"
        >
          发送
        </el-button>
      </div>
    </div>
  </div>
</el-col>
    </el-row>
<!-- 添加或修改电子病历对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="recordRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="患者姓名" prop="patientName">
          <el-input v-model="form.patientName" placeholder="请输入患者姓名" />
        </el-form-item>
        <el-form-item label="医生姓名" prop="doctorName">
          <el-input v-model="form.doctorName" placeholder="请输入医生姓名" />
        </el-form-item>
        <el-form-item label="科室名称" prop="deptName">
          <el-radio-group v-model="form.deptName">
            <el-radio
              v-for="dict in dept_name"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="病历标题" prop="recordTitle">
          <el-input v-model="form.recordTitle" placeholder="请输入病历标题" />
        </el-form-item>
        <el-form-item label="病历详细内容">
          <editor v-model="form.recordContent" :min-height="192"/>
        </el-form-item>
        <el-form-item label="病历类型" prop="recordType">
          <el-radio-group v-model="form.recordType">
            <el-radio
              v-for="dict in record_type"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="就诊日期" prop="visitDate">
          <el-date-picker clearable
            v-model="form.visitDate"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="请选择就诊日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="诊断结果" prop="diagnosis">
          <el-input v-model="form.diagnosis" placeholder="请输入诊断结果" />
        </el-form-item>
        <el-form-item label="治疗方案" prop="treatment">
          <el-input v-model="form.treatment" placeholder="请输入治疗方案" />
        </el-form-item>
        <el-form-item label="处方信息" prop="prescription">
          <el-input v-model="form.prescription" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="病历状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio
              v-for="dict in record_status"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="是否加密" prop="isEncrypted">
          <el-input v-model="form.isEncrypted" placeholder="请输入是否加密" />
        </el-form-item>
        <el-form-item label="访问级别" prop="accessLevel">
          <el-radio-group v-model="form.accessLevel">
            <el-radio
              v-for="dict in access_level"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
<!-- 病历详情对话框 -->
<el-dialog title="病历详情" v-model="detailOpen" width="800px" append-to-body>
  <el-form :model="detailForm" label-width="100px">
    <el-row>
      <el-col :span="12">
        <el-form-item label="病历ID：">{{ detailForm.recordId }}</el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="患者姓名：">{{ detailForm.patientName }}</el-form-item>
      </el-col>
    </el-row>
    
    <el-row>
      <el-col :span="12">
        <el-form-item label="医生姓名：">{{ detailForm.doctorName }}</el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="科室名称：">
          <dict-tag :options="dept_name" :value="detailForm.deptName"/>
        </el-form-item>
      </el-col>
    </el-row>
    
    <el-row>
      <el-col :span="12">
        <el-form-item label="病历类型：">
          <dict-tag :options="record_type" :value="detailForm.recordType"/>
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="就诊日期：">{{ parseTime(detailForm.visitDate, '{y}-{m}-{d}') }}</el-form-item>
      </el-col>
    </el-row>
    
    <el-row>
      <el-col :span="12">
        <el-form-item label="病历状态：">
          <dict-tag :options="record_status" :value="detailForm.status"/>
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="访问级别：">
          <dict-tag :options="access_level" :value="detailForm.accessLevel"/>
        </el-form-item>
      </el-col>
    </el-row>
    
    <el-row>
      <el-col :span="12">
        <el-form-item label="是否加密：">{{ detailForm.isEncrypted }}</el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="更新时间：">{{ parseTime(detailForm.updatedTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</el-form-item>
      </el-col>
    </el-row>
    
    <el-form-item label="病历标题：">{{ detailForm.recordTitle }}</el-form-item>
    <el-form-item label="诊断结果：">{{ detailForm.diagnosis }}</el-form-item>
    <el-form-item label="治疗方案：">{{ detailForm.treatment }}</el-form-item>
    <el-form-item label="处方信息：">{{ detailForm.prescription }}</el-form-item>
    <el-form-item label="病历内容：">
      <div v-html="detailForm.recordContent"></div>
    </el-form-item>
  </el-form>
  
  <template #footer>
    <div class="dialog-footer">
      <el-button @click="detailOpen = false">关闭</el-button>
      <el-button type="primary" @click="handleExportDetail">导出</el-button>
    </div>
  </template>
</el-dialog>
  </div>
</template>

<script setup name="Record">
import { listRecord, getRecord, delRecord, addRecord, updateRecord } from "@/api/system/record"
import axios from 'axios'
import { marked } from 'marked';
const { proxy } = getCurrentInstance()
const { record_status, access_level, dept_name, record_type } = proxy.useDict('record_status', 'access_level', 'dept_name', 'record_type')

const recordList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")
const daterangeVisitDate = ref([])

// 聊天相关变量
const chatVisible = ref(false)
const chatMessage = ref('')
const chatActivities = ref([
  {
    content: '⭐智能医疗助手：用户您好！请问有什么可以帮您的吗？',
    timestamp: new Date().toLocaleDateString() + " " + new Date().toLocaleTimeString(),
    color: '#0bbd87',
    type: 'system'
  }
])
const currentRecord = ref({})
let eventSource

// 在现有的变量声明后添加以下内容
const detailOpen = ref(false)
const detailForm = ref({})
const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    patientName: null,
    doctorName: null,
    deptName: null,
    visitDate: null,
  },
  rules: {
    patientName: [
      { required: true, message: "患者姓名不能为空", trigger: "blur" }
    ],
    doctorName: [
      { required: true, message: "医生姓名不能为空", trigger: "blur" }
    ],
    deptName: [
      { required: true, message: "科室名称不能为空", trigger: "change" }
    ],
    recordTitle: [
      { required: true, message: "病历标题不能为空", trigger: "blur" }
    ],
    recordContent: [
      { required: true, message: "病历详细内容不能为空", trigger: "blur" }
    ],
    recordType: [
      { required: true, message: "病历类型不能为空", trigger: "change" }
    ],
    visitDate: [
      { required: true, message: "就诊日期不能为空", trigger: "blur" }
    ],
    treatment: [
      { required: true, message: "治疗方案不能为空", trigger: "blur" }
    ],
    prescription: [
      { required: true, message: "处方信息不能为空", trigger: "blur" }
    ],
    status: [
      { required: true, message: "病历状态不能为空", trigger: "change" }
    ],
    isEncrypted: [
      { required: true, message: "是否加密不能为空", trigger: "blur" }
    ],
    accessLevel: [
      { required: true, message: "访问级别不能为空", trigger: "change" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询电子病历列表 */
function getList() {
  loading.value = true
  queryParams.value.params = {}
  if (null != daterangeVisitDate && '' != daterangeVisitDate) {
    queryParams.value.params["beginVisitDate"] = daterangeVisitDate.value[0]
    queryParams.value.params["endVisitDate"] = daterangeVisitDate.value[1]
  }
  listRecord(queryParams.value).then(response => {
    recordList.value = response.rows
    total.value = response.total
    loading.value = false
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
    recordId: null,
    patientName: null,
    doctorName: null,
    deptName: null,
    recordTitle: null,
    recordContent: null,
    recordType: null,
    visitDate: null,
    diagnosis: null,
    treatment: null,
    prescription: null,
    status: null,
    isEncrypted: null,
    accessLevel: null,
    createdTime: null,
    updatedTime: null
  }
  proxy.resetForm("recordRef")
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

/** 重置按钮操作 */
function resetQuery() {
  daterangeVisitDate.value = []
  proxy.resetForm("queryRef")
  handleQuery()
}

// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.recordId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加电子病历"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _recordId = row.recordId || ids.value
  getRecord(_recordId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改电子病历"
  })
}
// 在 methods 部分添加以下方法
/** 查看详情按钮操作 */
function handleView(row) {
  getRecord(row.recordId).then(response => {
    detailForm.value = response.data
    detailOpen.value = true
  })
}
/** 导出详情 */
function handleExportDetail() {
  proxy.download('system/record/export', {
    recordId: detailForm.value.recordId
  }, `record_${detailForm.value.recordId}_${new Date().getTime()}.xlsx`)
}
/** 提交按钮 */
function submitForm() {
  proxy.$refs["recordRef"].validate(valid => {
    if (valid) {
      if (form.value.recordId != null) {
        updateRecord(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addRecord(form.value).then(response => {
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
  const _recordIds = row.recordId || ids.value
  proxy.$modal.confirm('是否确认删除电子病历编号为"' + _recordIds + '"的数据项？').then(function() {
    return delRecord(_recordIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport(row) {
  proxy.$modal.confirm('是否确认导出"' + row.patientName + '"的病历信息？').then(function() {
    return proxy.download('system/record/export', {
      recordId: row.recordId
    }, `病历_${row.recordId}_${new Date().getTime()}.xlsx`)
  }).catch(() => {})
}

/** 打开聊天窗口 */
function openChat(row) {
  currentRecord.value = row
  chatVisible.value = true
  chatActivities.value = [
    {
      content: `⭐智能医疗助手：用户您好！您正在查看患者 ${row.patientName} 的病历。请问有什么可以帮您的?`,
      timestamp: new Date().toLocaleDateString() + " " + new Date().toLocaleTimeString(),
      color: '#0bbd87',
      type: 'system'
    }
  ]
}
/** 关闭聊天窗口 */
function closeChat() {
  chatVisible.value = false
  chatMessage.value = ''
  currentRecord.value = {}
}
/** 发送默认问题 */
function sendDefaultQuestion() {
  chatMessage.value = `请帮我总结 ${currentRecord.value.patientName} 的病情`
  sendChatMessage()
}

// 在 sendDefaultQuestion 方法后添加
/** 发送预测问题 */
function sendPredictionQuestion() {
  chatMessage.value = `请帮我预测 ${currentRecord.value.patientName} 的病情发展`
  sendChatMessage()
}
/** 发送聊天消息 */
function sendChatMessage() {
  if (!chatMessage.value.trim()) return
  
  // 添加用户消息到聊天记录
  const userMessage = chatMessage.value;
  chatActivities.value.push({
    content: `您: ${userMessage}`,
    timestamp: new Date().toLocaleDateString() + " " + new Date().toLocaleTimeString(),
    type: 'user'
  })

  // 显示等待提示
  const waitingIndex = chatActivities.value.length
  chatActivities.value.push({
    content: '智能医疗助手正在思考中...',
    timestamp: new Date().toLocaleDateString() + " " + new Date().toLocaleTimeString(),
    color: '#0bbd87',
    type: 'system'
  })
  
// 构造精简的消息，只传递病历ID和用户问题
  const message = `病历ID：${currentRecord.value.recordId}，问题：${userMessage}`;

  // 调用后端AI接口
  axios.get('http://localhost:8080/system/record/ai/chat', {
    params: {
      message: message
    },
    timeout: 20000 // 20秒超时
  }).then(response => {
    // 更新AI回复内容
    if (response.data) {
      const parsedContent=marked.parse(response.data);
      chatActivities.value[waitingIndex].content = `智能医疗助手: ${parsedContent}`
    } else {
      chatActivities.value[waitingIndex].content = '智能医疗助手: 抱歉，我没有理解您的问题，请再问一遍吧...'
    }
    chatMessage.value = ''
  }).catch(error => {
    console.error('AI接口调用失败:', error)
    let errorMsg = '智能医疗助手: 抱歉，系统出现错误，请稍后再试...';
    
    if (error.code === 'ECONNABORTED') {
      errorMsg = '智能医疗助手: 请求超时，请稍后再试...';
    } else if (error.response) {
      errorMsg = `智能医疗助手: 服务错误 (${error.response.status})，请稍后再试...`;
    } else if (error.request) {
      errorMsg = '智能医疗助手: 无法连接到服务，请检查网络连接...';
    }
    
    chatActivities.value[waitingIndex].content = errorMsg;
    chatMessage.value = ''
  })
}
getList()
</script>
<style scoped>
.chat-container {
  display: flex;
}

/* 确保表格有滚动条 */
.el-table {
  overflow: auto;
}

/* 聊天窗口高度适配 */
#chat {
  position: relative;
}
#chat button {
  position: absolute;
  right: 10px;
  bottom: 10px;
}

/* AI分析按钮样式 */
.ai-analysis-button {
  margin-left: 5px;
  background: linear-gradient(135deg, #ff69b4, #ff69b4cc);
  border: none;
  color: white;
  font-weight: bold;
  position: relative;
  overflow: hidden;
  transition: all 0.3s ease;
  box-shadow: 0 4px 8px rgba(255, 105, 180, 0.3);
  border-radius: 3px;
  padding: 0.5px 20px; /* 减小上下内边距，保持左右内边距 */
  font-size: 14px; /* 可选：减小字体大小 */
}

.ai-analysis-button:hover {
  background: linear-gradient(135deg, #ff69b4cc, #ff69b4);
  box-shadow: 0 6px 12px rgba(255, 105, 180, 0.4);
  transform: translateY(-2px);
}

.ai-analysis-button:before {
  content: '';
  position: absolute;
  top: -50%;
  left: -50%;
  width: 200%;
  height: 200%;
  background: linear-gradient(
    to bottom right,
    rgba(255, 255, 255, 0) 0%,
    rgba(255, 255, 255, 0.2) 50%,
    rgba(255, 255, 255, 0) 100%
  );
  transform: rotate(30deg);
  transition: all 0.6s ease;
  opacity: 0;
}

.ai-analysis-button:hover:before {
  opacity: 1;
  transform: rotate(30deg) translate(20%, 20%);
}

.ai-analysis-button:active {
  transform: translateY(0);
  box-shadow: 0 2px 4px rgba(255, 105, 180, 0.3);
}
</style>
