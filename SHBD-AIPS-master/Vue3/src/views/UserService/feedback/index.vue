<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="反馈类型" prop="fbType">
        <el-select v-model="queryParams.fbType" placeholder="请选择反馈类型" clearable>
          <el-option
            v-for="dict in feedback_type"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="处理状态" prop="fbStatus">
        <el-select v-model="queryParams.fbStatus" placeholder="请选择处理状态" clearable>
          <el-option
            v-for="dict in feedback_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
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
          v-hasPermi="['UserService:feedback:add']"
        >新增</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="feedbackList" @selection-change="handleSelectionChange">
      <el-table-column label="反馈类型" align="center" prop="fbType">
        <template #default="scope">
          <dict-tag :options="feedback_type" :value="scope.row.fbType"/>
        </template>
      </el-table-column>
      <el-table-column label="反馈内容" align="center" prop="fbContent" />
      <!-- <el-table-column label="反馈图片" align="center" prop="image" width="100">
        <template #default="scope">
          <image-preview :src="scope.row.image" :width="50" :height="50"/>
        </template>
      </el-table-column> -->
      <el-table-column label="处理状态" align="center" prop="fbStatus">
        <template #default="scope">
          <dict-tag :options="feedback_status" :value="scope.row.fbStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="处理结果说明" align="center" prop="fbResult" />
      <el-table-column label="提交时间" align="center" prop="submitTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.submitTime, '{y}-{m}-{d} {h}:{m}:{s}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="处理时间" align="center" prop="resolveTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.resolveTime, '{y}-{m}-{d} {h}:{m}:{s}') }}</span>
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

    <!-- 添加或修改反馈中心对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="feedbackRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="反馈类型" prop="fbType">
          <el-radio-group v-model="form.fbType">
            <el-radio
              v-for="dict in feedback_type"
              :key="dict.value"
              :label="parseInt(dict.value)"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="反馈内容" prop="fbContent">
          <el-input v-model="form.fbContent" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <!-- <el-form-item label="反馈图片" prop="image">
          <image-upload v-model="form.image"/>
        </el-form-item> -->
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

<script setup name="Feedback">
import { listFeedback, getFeedback, delFeedback, addFeedback, updateFeedback } from "@/api/UserService/feedback"

const { proxy } = getCurrentInstance()
const { feedback_type, feedback_status } = proxy.useDict('feedback_type', 'feedback_status')

const feedbackList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    fbType: null,
    fbStatus: null,
  },
  rules: {
    fbType: [
      { required: true, message: "反馈类型不能为空", trigger: "change" }
    ],
    fbContent: [
      { required: true, message: "反馈内容不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询反馈中心列表 */
function getList() {
  loading.value = true
  listFeedback(queryParams.value).then(response => {
    feedbackList.value = response.rows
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
    fdId: null,
    fbType: null,
    fbContent: null,
    image: null,
    fbStatus: null,
    fbResult: null,
    submitTime: null,
    resolveTime: null
  }
  proxy.resetForm("feedbackRef")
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

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加反馈"
}


/** 提交按钮 */
function submitForm() {
  proxy.$refs["feedbackRef"].validate(valid => {
    if (valid) {
      if (form.value.fdId != null) {
        updateFeedback(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addFeedback(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功")
          open.value = false
          getList()
        })
      }
    }
  })
}


getList()
</script>
