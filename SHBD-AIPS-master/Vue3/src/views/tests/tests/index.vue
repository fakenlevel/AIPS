<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="测试名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入测试名称"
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
          v-hasPermi="['tests:tests:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['tests:tests:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['tests:tests:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['tests:tests:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="testsList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="测试编号自增ID" align="center" prop="testId" />
      <el-table-column label="测试名称" align="center" prop="name" />
      <el-table-column label="测试题目数量" align="center" prop="amount" />
      <el-table-column label="题目内容" align="center" prop="questions" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['tests:tests:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['tests:tests:remove']">删除</el-button>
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

    <!-- 添加或修改测试信息对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="testsRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="测试名称" prop="name">
          <el-input v-model="form.name" placeholder="请输入测试名称" />
        </el-form-item>
        <el-form-item label="测试题目数量" prop="amount">
          <el-input v-model="form.amount" placeholder="请输入测试题目数量" />
        </el-form-item>
        <el-form-item label="题目内容" prop="questions">
          <el-input v-model="form.questions" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="题目答案" prop="testAnswers">
          <el-input v-model="form.testAnswers" type="textarea" placeholder="请输入内容" />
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

<script setup name="Tests">
import { listTests, getTests, delTests, addTests, updateTests } from "@/api/tests/tests"

const { proxy } = getCurrentInstance()

const testsList = ref([])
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
    name: null,
    questions: null,
  },
  rules: {
    name: [
      { required: true, message: "测试名称不能为空", trigger: "blur" }
    ],
    amount: [
      { required: true, message: "测试题目数量不能为空", trigger: "blur" }
    ],
    questions: [
      { required: true, message: "题目内容不能为空", trigger: "blur" }
    ],
    testAnswers: [
      { required: true, message: "题目答案不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询测试信息列表 */
function getList() {
  loading.value = true
  listTests(queryParams.value).then(response => {
    testsList.value = response.rows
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
    testId: null,
    name: null,
    amount: null,
    questions: null,
    testAnswers: null,
    createTime: null
  }
  proxy.resetForm("testsRef")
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
  ids.value = selection.map(item => item.testId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加测试信息"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _testId = row.testId || ids.value
  getTests(_testId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改测试信息"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["testsRef"].validate(valid => {
    if (valid) {
      if (form.value.testId != null) {
        updateTests(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addTests(form.value).then(response => {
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
  const _testIds = row.testId || ids.value
  proxy.$modal.confirm('是否确认删除测试信息编号为"' + _testIds + '"的数据项？').then(function() {
    return delTests(_testIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('tests/tests/export', {
    ...queryParams.value
  }, `tests_${new Date().getTime()}.xlsx`)
}

getList()
</script>
