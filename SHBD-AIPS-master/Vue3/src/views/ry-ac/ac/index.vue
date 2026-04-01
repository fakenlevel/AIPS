<template>
    <HeaderNav />
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="公告标题" prop="acTitle">
        <el-input
          v-model="queryParams.acTitle"
          placeholder="请输入公告标题"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="公告来源" prop="author">
        <el-input
          v-model="queryParams.author"
          placeholder="请输入公告来源"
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
          v-hasPermi="['ry-ac:ac:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['ry-ac:ac:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['ry-ac:ac:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['ry-ac:ac:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="acList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="公告表自增ID" align="center" prop="acId" />
      <el-table-column label="公告标题" align="center" prop="acTitle" />
      <el-table-column label="公告来源" align="center" prop="author" />
      <el-table-column label="用户ID" align="center" prop="userId" />
      <el-table-column label="发布账号" align="center" prop="username" />
      <el-table-column label="发布时间" align="center" prop="time" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.time, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="公告内容" align="center" prop="context" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['ry-ac:ac:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['ry-ac:ac:remove']">删除</el-button>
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

    <!-- 添加或修改公告信息对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="acRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="公告标题" prop="acTitle">
          <el-input v-model="form.acTitle" placeholder="请输入公告标题" />
        </el-form-item>
        <el-form-item label="公告来源" prop="author">
          <el-input v-model="form.author" placeholder="请输入公告来源" />
        </el-form-item>
        <el-form-item label="用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入用户ID" />
        </el-form-item>
        <el-form-item label="发布账号" prop="username">
          <el-input v-model="form.username" placeholder="请输入发布账号" />
        </el-form-item>
        <el-form-item label="发布时间" prop="time">
          <el-date-picker clearable
            v-model="form.time"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="请选择发布时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="公告内容" prop="context">
          <el-input v-model="form.context" type="textarea" placeholder="请输入内容" />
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

<script setup name="Ac">
import { listAc, getAc, delAc, addAc, updateAc } from "@/api/ry-ac/ac"
import HeaderNav from '@/views/desk-notices/header.vue'

const { proxy } = getCurrentInstance()

const acList = ref([])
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
    acTitle: null,
    author: null,
    userId: null,
    username: null,
    time: null,
    context: null,
  },
  rules: {
    acTitle: [
      { required: true, message: "公告标题不能为空", trigger: "blur" }
    ],
    author: [
      { required: true, message: "公告来源不能为空", trigger: "blur" }
    ],
    userId: [
      { required: true, message: "用户ID不能为空", trigger: "blur" }
    ],
    username: [
      { required: true, message: "发布账号不能为空", trigger: "blur" }
    ],
    context: [
      { required: true, message: "公告内容不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询公告信息列表 */
function getList() {
  loading.value = true
  listAc(queryParams.value).then(response => {
    acList.value = response.rows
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
    acId: null,
    acTitle: null,
    author: null,
    userId: null,
    username: null,
    time: null,
    context: null,
    updateTime: null
  }
  proxy.resetForm("acRef")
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
  ids.value = selection.map(item => item.acId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加公告信息"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _acId = row.acId || ids.value
  getAc(_acId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改公告信息"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["acRef"].validate(valid => {
    if (valid) {
      if (form.value.acId != null) {
        updateAc(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addAc(form.value).then(response => {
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
  const _acIds = row.acId || ids.value
  proxy.$modal.confirm('是否确认删除公告信息编号为"' + _acIds + '"的数据项？').then(function() {
    return delAc(_acIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('ry-ac/ac/export', {
    ...queryParams.value
  }, `ac_${new Date().getTime()}.xlsx`)
}

getList()
</script>
