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
      <el-form-item label="提交时间" prop="submitTime">
        <el-date-picker clearable
          v-model="queryParams.submitTime"
          type="date"
          value-format="YYYY-MM-DD"
          placeholder="请选择提交时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="处理时间" prop="resolveTime">
        <el-date-picker clearable
          v-model="queryParams.resolveTime"
          type="date"
          value-format="YYYY-MM-DD"
          placeholder="请选择处理时间">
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
          v-hasPermi="['UserService:reslove:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['UserService:reslove:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['UserService:reslove:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['UserService:reslove:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="resloveList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="反馈id" align="center" prop="fdId" />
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
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['UserService:reslove:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['UserService:reslove:remove']">删除</el-button>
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

    <!-- 添加或修改反馈处理对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="resloveRef" :model="form" :rules="rules" label-width="80px">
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
        <el-form-item label="处理状态" prop="fbStatus">
          <el-radio-group v-model="form.fbStatus">
            <el-radio
              v-for="dict in feedback_status"
              :key="dict.value"
              :label="parseInt(dict.value)"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="处理结果说明" prop="fbResult">
          <el-input v-model="form.fbResult" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="提交时间" prop="submitTime">
          <el-date-picker clearable
            v-model="form.submitTime"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="请选择提交时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="处理时间" prop="resolveTime">
          <el-date-picker clearable
            v-model="form.resolveTime"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="请选择处理时间">
          </el-date-picker>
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

<script setup name="Reslove">
import { listReslove, getReslove, delReslove, addReslove, updateReslove } from "@/api/UserService/reslove"

const { proxy } = getCurrentInstance()
const { feedback_type, feedback_status } = proxy.useDict('feedback_type', 'feedback_status')

const resloveList = ref([])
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
    fbContent: null,
    image: null,
    fbStatus: null,
    fbResult: null,
    submitTime: null,
    resolveTime: null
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

/** 查询反馈处理列表 */
function getList() {
  loading.value = true
  listReslove(queryParams.value).then(response => {
    resloveList.value = response.rows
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
  proxy.resetForm("resloveRef")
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
  ids.value = selection.map(item => item.fdId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加反馈处理"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _fdId = row.fdId || ids.value
  getReslove(_fdId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改反馈处理"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["resloveRef"].validate(valid => {
    if (valid) {
      if (form.value.fdId != null) {
        updateReslove(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addReslove(form.value).then(response => {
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
  const _fdIds = row.fdId || ids.value
  proxy.$modal.confirm('是否确认删除反馈处理编号为"' + _fdIds + '"的数据项？').then(function() {
    return delReslove(_fdIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('UserService/reslove/export', {
    ...queryParams.value
  }, `reslove_${new Date().getTime()}.xlsx`)
}

getList()
</script>
