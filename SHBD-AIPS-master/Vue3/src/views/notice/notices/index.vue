<template>
  <HeaderNav />
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="通知标题" prop="noticeTitle">
        <el-input
          v-model="queryParams.noticeTitle"
          placeholder="请输入通知标题"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="通知来源" prop="author">
        <el-input
          v-model="queryParams.author"
          placeholder="请输入通知来源"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用户ID" prop="userId">
        <el-input
          v-model="queryParams.userId"
          placeholder="请输入用户ID"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="发布账号" prop="username">
        <el-input
          v-model="queryParams.username"
          placeholder="请输入发布账号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="发布时间" prop="time">
        <el-date-picker clearable
          v-model="queryParams.time"
          type="date"
          value-format="YYYY-MM-DD"
          placeholder="请选择发布时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="紧急程度" prop="urgent">
        <el-select v-model="queryParams.urgent" placeholder="请选择紧急程度" clearable>
          <el-option
            v-for="dict in urgent"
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
          v-hasPermi="['notice:notices:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['notice:notices:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['notice:notices:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['notice:notices:export']"
        >导出</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
        type="warning"
        plain
        icon="Download"
        @click="$router.push('/desk-notices')"
        v-hasPermi="['notice:notices:export']"
        >前台</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="noticesList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <!-- <el-table-column label="通知表自增ID" align="center" prop="noticeId" /> -->
      <el-table-column label="通知标题" align="center" prop="noticeTitle" />
      <el-table-column label="紧急程度" align="center" prop="urgent">
        <template #default="scope">
          <dict-tag :options="urgent" :value="scope.row.urgent"/>
        </template>
      </el-table-column>
      <el-table-column label="通知来源" align="center" prop="author" />
      <el-table-column label="用户ID" align="center" prop="userId" />
      <el-table-column label="发布账号" align="center" prop="username" />
     
      <el-table-column label="通知内容" align="center" prop="context" show-overflow-tooltip/>
      <el-table-column label="发布时间" align="center" prop="time" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.time, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="更新时间" align="center" prop="updateTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.updateTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
     
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['notice:notices:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['notice:notices:remove']">删除</el-button>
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

    <!-- 添加或修改通知编辑与管理对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="noticesRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="通知标题" prop="noticeTitle">
          <el-input v-model="form.noticeTitle" placeholder="请输入通知标题" />
        </el-form-item>
        <el-form-item label="通知来源" prop="author">
          <el-input v-model="form.author" placeholder="请输入通知来源" />
        </el-form-item>
        <el-form-item label="用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入用户ID" />
        </el-form-item>
        <el-form-item label="发布账号" prop="username">
          <el-input v-model="form.username" placeholder="请输入发布账号" />
        </el-form-item>
        <el-form-item label="通知内容" prop="context">
          <el-input v-model="form.context" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="紧急程度" prop="urgent">
          <el-select v-model="form.urgent" placeholder="请选择紧急程度">
            <el-option
              v-for="dict in urgent"
              :key="dict.value"
              :label="dict.label"
              :value="parseInt(dict.value)"
            ></el-option>
          </el-select>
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

<script setup name="Notices">
import { listNotices, getNotices, delNotices, addNotices, updateNotices } from "@/api/notice/notices"
import HeaderNav from '@/views/desk-notices/header.vue'

const { proxy } = getCurrentInstance()
const { urgent } = proxy.useDict('urgent')

const noticesList = ref([])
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
    noticeTitle: null,
    author: null,
    userId: null,
    username: null,
    time: null,
    urgent: null
  },
  rules: {
    noticeTitle: [
      { required: true, message: "通知标题不能为空", trigger: "blur" }
    ],
    author: [
      { required: true, message: "通知来源不能为空", trigger: "blur" }
    ],
    userId: [
      { required: true, message: "用户ID不能为空", trigger: "blur" }
    ],
    username: [
      { required: true, message: "发布账号不能为空", trigger: "blur" }
    ],
    context: [
      { required: true, message: "通知内容不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询通知编辑与管理列表 */
function getList() {
  loading.value = true
  listNotices(queryParams.value).then(response => {
    noticesList.value = response.rows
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
    noticeId: null,
    noticeTitle: null,
    author: null,
    userId: null,
    username: null,
    time: null,
    context: null,
    updateTime: null,
    urgent: null
  }
  proxy.resetForm("noticesRef")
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
  ids.value = selection.map(item => item.noticeId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加通知编辑与管理"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _noticeId = row.noticeId || ids.value
  getNotices(_noticeId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改通知编辑与管理"
  })
}
function parseTime(time, pattern) {
  const date = new Date(time)
  const format = (n) => n.toString().padStart(2, '0')
  const year = date.getFullYear()
  const month = format(date.getMonth() + 1)
  const day = format(date.getDate())
  if (pattern === '{y}-{m}-{d}') {
    return `${year}-${month}-${day}`
  }
  return date.toISOString()
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["noticesRef"].validate(valid => {
    if (valid) {

      if (form.value.noticeId == null) {
        form.value.time = parseTime(new Date(), '{y}-{m}-{d}')
      }


      if (form.value.noticeId != null) {
        updateNotices(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addNotices(form.value).then(response => {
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
  const _noticeIds = row.noticeId || ids.value
  proxy.$modal.confirm('是否确认删除通知编辑与管理编号为"' + _noticeIds + '"的数据项？').then(function() {
    return delNotices(_noticeIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('notice/notices/export', {
    ...queryParams.value
  }, `notices_${new Date().getTime()}.xlsx`)
}

getList()
</script>
