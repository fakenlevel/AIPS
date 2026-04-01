<template>
  <HeaderNav />
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="新闻标题" prop="newsTitle">
        <el-input v-model="queryParams.newsTitle" placeholder="请输入新闻标题" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="新闻作者" prop="author">
        <el-input v-model="queryParams.author" placeholder="请输入新闻作者" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="用户ID" prop="userId">
        <el-input v-model="queryParams.userId" placeholder="请输入用户ID" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="发布账号" prop="username">
        <el-input v-model="queryParams.username" placeholder="请输入发布账号" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="发布时间" prop="time">
        <el-date-picker clearable v-model="queryParams.time" type="date" value-format="YYYY-MM-DD"
          placeholder="请选择发布时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="内容分区" prop="area">
        <el-select v-model="queryParams.area" placeholder="请选择内容分区" clearable>
          <el-option v-for="dict in area" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['news:news:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['news:news:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['news:news:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport"
          v-hasPermi="['news:news:export']">导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="newsList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="新闻表自增ID" align="center" prop="newsId" />
      <el-table-column label="新闻标题" align="center" prop="newsTitle" />
      <el-table-column label="新闻作者" align="center" prop="author" />
      <el-table-column label="用户ID" align="center" prop="userId" />
      <el-table-column label="发布账号" align="center" prop="username" />
      <el-table-column label="发布时间" align="center" prop="time" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.time, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="文章内容" align="center" prop="context">
        <template #default="scope">
          <div style="white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 200px;">
            {{ scope.row.context }}
          </div>
        </template>
      </el-table-column>
      <el-table-column label="封面图路径" align="center" prop="image" width="100">
        <template #default="scope">
          <image-preview :src="scope.row.image" :width="50" :height="50" />
        </template>
      </el-table-column>
      <el-table-column label="内容分区" align="center" prop="area">
        <template #default="scope">
          <dict-tag :options="area" :value="scope.row.area" />
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)"
            v-hasPermi="['news:news:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
            v-hasPermi="['news:news:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.pageNum" v-model:limit="queryParams.pageSize"
      @pagination="getList" />

    <!-- 添加或修改新闻对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="newsRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="新闻标题" prop="newsTitle">
          <el-input v-model="form.newsTitle" placeholder="请输入新闻标题" />
        </el-form-item>
        <el-form-item label="新闻作者" prop="author">
          <el-input v-model="form.author" placeholder="请输入新闻作者" />
        </el-form-item>
        <el-form-item label="用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入用户ID" />
        </el-form-item>
        <el-form-item label="发布账号" prop="username">
          <el-input v-model="form.username" placeholder="请输入发布账号" />
        </el-form-item>
        <el-form-item label="发布时间" prop="time">
          <el-date-picker clearable v-model="form.time" type="date" value-format="YYYY-MM-DD" placeholder="请选择发布时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="文章内容" prop="context">
          <el-input v-model="form.context" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="封面图路径" prop="image">
          <image-upload v-model="form.image" />
        </el-form-item>
        <el-form-item label="内容分区" prop="area">
          <el-select v-model="form.area" placeholder="请选择内容分区">
            <el-option v-for="dict in area" :key="dict.value" :label="dict.label"
              :value="parseInt(dict.value)"></el-option>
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

<script setup name="News">
import { listNews, getNews, delNews, addNews, updateNews } from "@/api/news/news"
import HeaderNav from '@/views/desk-notices/header.vue'

const { proxy } = getCurrentInstance()
const { area } = proxy.useDict('area')

const newsList = ref([])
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
    newsTitle: null,
    author: null,
    userId: null,
    username: null,
    time: null,
    context: null,
    image: null,
    area: null,
  },
  rules: {
    newsTitle: [
      { required: true, message: "新闻标题不能为空", trigger: "blur" }
    ],
    author: [
      { required: true, message: "新闻作者不能为空", trigger: "blur" }
    ],
    context: [
      { required: true, message: "文章内容不能为空", trigger: "blur" }
    ],
    area: [
      { required: true, message: "内容分区不能为空", trigger: "change" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询新闻列表 */
function getList() {
  loading.value = true
  listNews(queryParams.value).then(response => {
    newsList.value = response.rows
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
    newsId: null,
    newsTitle: null,
    author: null,
    userId: null,
    username: null,
    time: null,
    context: null,
    image: null,
    area: null,
    updateTime: null
  }
  proxy.resetForm("newsRef")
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
  ids.value = selection.map(item => item.newsId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加新闻"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _newsId = row.newsId || ids.value
  getNews(_newsId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改新闻"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["newsRef"].validate(valid => {
    if (valid) {
      if (form.value.newsId != null) {
        updateNews(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addNews(form.value).then(response => {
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
  const _newsIds = row.newsId || ids.value
  proxy.$modal.confirm('是否确认删除新闻编号为"' + _newsIds + '"的数据项？').then(function () {
    return delNews(_newsIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => { })
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('news/news/export', {
    ...queryParams.value
  }, `news_${new Date().getTime()}.xlsx`)
}

getList()
</script>
