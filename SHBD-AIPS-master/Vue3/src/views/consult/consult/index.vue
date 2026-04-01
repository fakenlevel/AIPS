<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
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
          v-hasPermi="['consult:consult:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['consult:consult:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['consult:consult:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['consult:consult:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="consultList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="咨询编号" align="center" prop="consultId" />
      <el-table-column label="咨询者" align="center" prop="consultUser" />
      <el-table-column label="回答者" align="center" prop="consultant" />
      <el-table-column label="咨询时间" align="center" prop="askTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.askTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="咨询内容" align="center" prop="consultationContent" />
      <el-table-column label="回复时间" align="center" prop="answerTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.answerTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="回复内容" align="center" prop="advice" />
      <el-table-column label="咨询状态" align="center" prop="status" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['consult:consult:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['consult:consult:remove']">删除</el-button>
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

 <!-- 添加在线咨询聊天区域 -->
    <div class="chat-container" v-if="showChat">
      <div class="chat-header">
        <h3>在线咨询</h3>
        <el-button type="danger" size="small" @click="closeChat">关闭</el-button>
      </div>
      
      <div class="chat-messages" ref="chatMessages">
        <div 
          v-for="(message, index) in messages" 
          :key="index" 
          :class="['message', getMessageClass(message)]"
        >
          <div class="message-content">
            <div class="sender">{{ message.from }}</div>
            <div class="content">{{ message.content }}</div>
            <div class="time">{{ formatTime(message.time) }}</div>
          </div>
        </div>
      </div>
      
      <div class="chat-input">
        <el-input 
          v-model="inputMessage" 
          placeholder="请输入消息..."
          @keyup.enter.native="sendMessage"
        />
        <el-button type="primary" @click="sendMessage" :disabled="!isServiceOnline">发送</el-button>
      </div>
      
      <div class="chat-status">
        <span :class="['status-indicator', { online: isServiceOnline }]"></span>
        {{ isServiceOnline ? '客服在线' : '客服离线' }}
      </div>
    </div>
    
    <!-- 添加在线咨询按钮 -->
    <div class="chat-toggle" v-if="!showChat">
      <el-badge :is-dot="hasNewMessage">
        <el-button type="primary" @click="openChat">在线咨询</el-button>
      </el-badge>
    </div>

    <!-- 添加或修改咨询对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="consultRef" :model="form" :rules="rules" label-width="80px">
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

<script>import { listConsult, getConsult, delConsult, addConsult, updateConsult } from "@/api/consult/consult";

export default {
  name: "Consult",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 咨询数据
      consultList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        consultationContent: null,
        advice: null,
        status: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
      },
      
      // 在线咨询相关数据
      showChat: false,
      inputMessage: '',
      messages: [],
      currentUserId: 'user_' + Date.now(), // 简单的用户ID生成
      pollingTimer: null,
      isServiceOnline: false,
      hasNewMessage: false,
      lastCheckTime: new Date()
    };
  },
  
  created() {
    this.getList();
  },
  
  beforeUnmount() { // Vue 3使用beforeUnmount而不是beforeDestroy
    this.stopPolling();
  },
  
  methods: {
    /** 查询咨询列表 */
    getList() {
      this.loading = true;
      listConsult(this.queryParams).then(response => {
        this.consultList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    
    // 表单重置
    reset() {
      this.form = {
        consultId: null,
        consultUser: null,
        consultant: null,
        askTime: null,
        consultationContent: null,
        answerTime: null,
        advice: null,
        status: null
      };
      this.resetForm("consultRef");
    },
    
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryRef");
      this.handleQuery();
    },
    
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.consultId)
      this.single = selection.length != 1
      this.multiple = !selection.length
    },
    
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加咨询";
    },
    
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const _consultId = row.consultId || this.ids
      getConsult(_consultId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改咨询";
      });
    },
    
    /** 提交按钮 */
    submitForm() {
      this.$refs["consultRef"].validate(valid => {
        if (valid) {
          if (this.form.consultId != null) {
            updateConsult(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addConsult(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    
    /** 删除按钮操作 */
    handleDelete(row) {
      const _consultIds = row.consultId || this.ids;
      this.$modal.confirm('是否确认删除咨询编号为"' + _consultIds + '"的数据项？').then(function() {
        return delConsult(_consultIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    
    /** 导出按钮操作 */
    handleExport() {
      this.$modal.msgWarning("暂不支持导出");
    },
    
    // 在线咨询相关方法
    openChat() {
      this.showChat = true;
      this.hasNewMessage = false;
      this.startPolling();
    },
    
    closeChat() {
      this.showChat = false;
      this.stopPolling();
    },
    
    startPolling() {
      // 标记用户在线
      this.setUserOnline();
      
      // 每3秒轮询一次新消息和在线状态
      this.pollingTimer = setInterval(() => {
        this.pollMessages();
        this.checkOnlineStatus();
      }, 3000);
    },
    
    stopPolling() {
      if (this.pollingTimer) {
        clearInterval(this.pollingTimer);
        this.pollingTimer = null;
      }
      // 标记用户离线
      this.setUserOffline();
    },
    
    async pollMessages() {
      try {
        const response = await fetch(`/consult/consult/poll-messages/${this.currentUserId}`);
        const data = await response.json();
        
        if (data.code === 0 && data.messages.length > 0) {
          this.messages.push(...data.messages);
          this.hasNewMessage = !this.showChat;
          this.scrollToBottom();
        }
      } catch (error) {
        console.error('轮询消息失败:', error);
      }
    },
    
    async checkOnlineStatus() {
      try {
        const response = await fetch('/consult/consult/online-status');
        const data = await response.json();
        
        if (data.code === 0) {
          this.isServiceOnline = data.online;
        }
      } catch (error) {
        console.error('检查在线状态失败:', error);
      }
    },
    
    async sendMessage() {
      if (this.inputMessage.trim() !== '') {
        const message = {
          type: 'user',
          from: this.currentUserId,
          to: 'service',
          content: this.inputMessage
        };
        
        try {
          const response = await fetch('/consult/consult/send-message', {
            method: 'POST',
            headers: {
              'Content-Type': 'application/json'
            },
            body: JSON.stringify(message)
          });
          
          const data = await response.json();
          if (data.code === 0) {
            // 添加到本地消息列表
            this.messages.push({
              ...message,
              time: new Date()
            });
            this.inputMessage = '';
            this.scrollToBottom();
          }
        } catch (error) {
          this.$modal.msgError('发送消息失败');
          console.error('发送消息失败:', error);
        }
      }
    },
    
    async setUserOnline() {
      try {
        await fetch(`/consult/consult/online/${this.currentUserId}`, {
          method: 'POST'
        });
      } catch (error) {
        console.error('设置在线状态失败:', error);
      }
    },
    
    async setUserOffline() {
      try {
        await fetch(`/consult/consult/offline/${this.currentUserId}`, {
          method: 'POST'
        });
      } catch (error) {
        console.error('设置离线状态失败:', error);
      }
    },
    
    getMessageClass(message) {
      if (message.type === 'system') {
        return 'system';
      } else if (message.type === 'user') {
        return 'user';
      } else {
        return 'service';
      }
    },
    
    scrollToBottom() {
      this.$nextTick(() => {
        const container = this.$refs.chatMessages;
        if (container) {
          container.scrollTop = container.scrollHeight;
        }
      });
    },
    
    formatTime(time) {
      if (!time) return '';
      const date = new Date(time);
      return `${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')}:${date.getSeconds().toString().padStart(2, '0')}`;
    },
    // 发送消息给客服
  async sendMessage() {
    if (this.inputMessage.trim() !== '') {
      const message = {
        type: 'user',
        from: this.currentUserId,
        to: 'service',
        content: this.inputMessage
      };
      
      try {
        const response = await fetch('/consult/consult/send-message', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify(message)
        });
        
        const data = await response.json();
        if (data.code === 0) {
          // 添加到本地消息列表
          this.messages.push({
            ...message,
            time: new Date()
          });
          this.inputMessage = '';
          this.scrollToBottom();
        }
      } catch (error) {
        this.$modal.msgError('发送消息失败');
        console.error('发送消息失败:', error);
      }
    }
  },
  
  // 轮询获取客服回复
  async pollMessages() {
    try {
      const response = await fetch(`/consult/consult/user/poll-messages/${this.currentUserId}`);
      const data = await response.json();
      
      if (data.code === 0 && data.messages.length > 0) {
        this.messages.push(...data.messages);
        this.hasNewMessage = !this.showChat;
        this.scrollToBottom();
      }
    } catch (error) {
      console.error('轮询消息失败:', error);
    }
  },
  
  // 用户上线
  async setUserOnline() {
    try {
      await fetch(`/consult/consult/user/online/${this.currentUserId}`, {
        method: 'POST'
      });
    } catch (error) {
      console.error('设置用户在线状态失败:', error);
    }
  },
  
  // 用户下线
  async setUserOffline() {
    try {
      await fetch(`/consult/consult/user/offline/${this.currentUserId}`, {
        method: 'POST'
      });
    } catch (error) {
      console.error('设置用户离线状态失败:', error);
    }
  }
  }
};
</script>

<style scoped>.chat-container {
  position: fixed;
  bottom: 20px;
  left: 50%;
  width: 400px;
  height: 500px;
  border: 1px solid #ddd;
  border-radius: 4px;
  background: white;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  z-index: 1000;
}

.chat-header {
  padding: 10px;
  border-bottom: 1px solid #eee;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.chat-messages {
  flex: 1;
  padding: 10px;
  overflow-y: auto;
  background: #f5f5f5;
}

.message {
  margin-bottom: 10px;
  display: flex;
}

.message.user {
  justify-content: flex-end;
}

.message.service, .message.system {
  justify-content: flex-start;
}

.message-content {
  max-width: 80%;
  padding: 8px 12px;
  border-radius: 4px;
  word-wrap: break-word;
}

.message.user .message-content {
  background: #1890ff;
  color: white;
}

.message.service .message-content {
  background: #fff;
  border: 1px solid #ddd;
}

.message.system .message-content {
  background: #f0f0f0;
  color: #999;
  font-size: 12px;
  text-align: center;
}

.sender {
  font-size: 12px;
  font-weight: bold;
  margin-bottom: 2px;
}

.content {
  margin-bottom: 4px;
}

.time {
  font-size: 10px;
  color: #999;
  text-align: right;
}

.chat-input {
  padding: 10px;
  border-top: 1px solid #eee;
  display: flex;
  gap: 10px;
}

.chat-status {
  padding: 5px 10px;
  border-top: 1px solid #eee;
  font-size: 12px;
  color: #666;
  display: flex;
  align-items: center;
}

.status-indicator {
  display: inline-block;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background-color: #ccc;
  margin-right: 5px;
}

.status-indicator.online {
  background-color: #52c41a;
}

.chat-toggle {
  position: fixed;
  bottom: 20px;
  left: 50%;
  z-index: 999;
}
</style>