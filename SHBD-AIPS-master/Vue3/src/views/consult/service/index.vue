<template>
  <div class="app-container">
    <div class="service-container">
      <div class="service-header">
        <h3>客服工作台</h3>
        <el-button 
          :type="isServiceOnline ? 'success' : 'danger'" 
          size="small" 
          @click="toggleServiceStatus"
        >
          {{ isServiceOnline ? '在线中' : '点击上线' }}
        </el-button>
      </div>
      
      <div class="service-content">
        <div class="chat-area">
          <div class="chat-header" v-if="chatUser">
            正在与用户 {{ chatUser }} 聊天
            <el-button type="danger" size="small" @click="closeChat">关闭聊天</el-button>
          </div>
          
          <div class="chat-messages" ref="serviceChatMessages">
            <div 
              v-for="(message, index) in chatMessages" 
              :key="index" 
              :class="['message', message.type]"
            >
              <div class="message-content">
                <div class="sender">{{ message.type === 'user' ? '用户' : '我' }}</div>
                <div class="content">{{ message.content }}</div>
                <div class="time">{{ formatTime(message.time) }}</div>
              </div>
            </div>
          </div>
          
          <div class="chat-input" v-if="chatUser">
            <el-input 
              v-model="replyMessage" 
              placeholder="请输入回复内容..."
              @keyup.enter.native="sendReply"
            />
            <el-button type="primary" @click="sendReply">发送</el-button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>import { 
  serviceOnline, 
  serviceOffline, 
  servicePollMessages, 
  sendMessage, 
  getOnlineStatus 
} from "@/api/consult/consult";

export default {
  name: "ServiceConsult",
  data() {
    return {
      serviceId: 'service_' + Date.now(),
      isServiceOnline: false,
      pollingTimer: null,
      chatUser: null,
      chatMessages: [],
      replyMessage: ''
    };
  },
  
  mounted() {
    // 组件挂载时不自动上线，需要手动点击
  },
  
  beforeUnmount() {
    this.setServiceOffline();
    this.stopPolling();
  },
  
  methods: {
    // 切换客服在线状态
    toggleServiceStatus() {
      if (this.isServiceOnline) {
        this.setServiceOffline();
      } else {
        this.setServiceOnline();
      }
    },
    
    // 客服上线
    async setServiceOnline() {
      try {
        const response = await serviceOnline(this.serviceId);
        if (response.code === 0) {
          this.isServiceOnline = true;
          this.startPolling();
          this.$message.success('客服上线成功');
        }
      } catch (error) {
        this.$message.error('客服上线失败');
        console.error('客服上线失败:', error);
      }
    },
    
    // 客服下线
    async setServiceOffline() {
      try {
        const response = await serviceOffline(this.serviceId);
        if (response.code === 0) {
          this.isServiceOnline = false;
          this.stopPolling();
          this.closeChat();
          this.$message.success('客服下线成功');
        }
      } catch (error) {
        this.$message.error('客服下线失败');
        console.error('客服下线失败:', error);
      }
    },
    
    // 开始轮询
    startPolling() {
      this.pollingTimer = setInterval(() => {
        this.pollMessages();
      }, 3000);
    },
    
    // 停止轮询
    stopPolling() {
      if (this.pollingTimer) {
        clearInterval(this.pollingTimer);
        this.pollingTimer = null;
      }
    },
    
    // 轮询获取新消息
    async pollMessages() {
      try {
        const response = await servicePollMessages();
        if (response.code === 0 && response.messages.length > 0) {
          // 处理新消息
          response.messages.forEach(message => {
            // 如果是新用户的消息，设置当前聊天用户
            if (!this.chatUser) {
              this.chatUser = message.from;
            }
            
            // 如果消息来自当前聊天用户，添加到聊天记录
            if (this.chatUser === message.from) {
              this.chatMessages.push(message);
            }
          });
          
          this.scrollToBottom();
        }
      } catch (error) {
        console.error('轮询消息失败:', error);
      }
    },
    
    // 发送回复
    async sendReply() {
      if (this.replyMessage.trim() !== '' && this.chatUser) {
        const message = {
          type: 'service',
          from: this.serviceId,
          to: this.chatUser,
          content: this.replyMessage
        };
        
        try {
          const response = await sendMessage(message);
          if (response.code === 0) {
            // 添加到本地消息列表
            this.chatMessages.push({
              ...message,
              time: new Date()
            });
            this.replyMessage = '';
            this.scrollToBottom();
          }
        } catch (error) {
          this.$message.error('发送回复失败');
          console.error('发送回复失败:', error);
        }
      }
    },
    
    // 关闭聊天
    closeChat() {
      this.chatUser = null;
      this.chatMessages = [];
    },
    
    scrollToBottom() {
      this.$nextTick(() => {
        const container = this.$refs.serviceChatMessages;
        if (container) {
          container.scrollTop = container.scrollHeight;
        }
      });
    },
    
    formatTime(time) {
      if (!time) return '';
      const date = new Date(time);
      return `${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')}:${date.getSeconds().toString().padStart(2, '0')}`;
    }
  }
};
</script>

<style scoped>
.service-container {
  height: calc(100vh - 120px);
  display: flex;
  flex-direction: column;
}

.service-header {
  padding: 10px;
  border-bottom: 1px solid #eee;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.service-content {
  flex: 1;
  padding: 20px;
}

.chat-area {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.chat-header {
  padding: 10px;
  border-bottom: 1px solid #eee;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #f5f5f5;
}

.chat-messages {
  flex: 1;
  padding: 10px;
  overflow-y: auto;
  background: #f9f9f9;
  margin-bottom: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
}

.message {
  margin-bottom: 10px;
  display: flex;
}

.message.user {
  justify-content: flex-start;
}

.message.service {
  justify-content: flex-end;
}

.message-content {
  max-width: 80%;
  padding: 8px 12px;
  border-radius: 4px;
  word-wrap: break-word;
}

.message.user .message-content {
  background: #fff;
  border: 1px solid #ddd;
}

.message.service .message-content {
  background: #1890ff;
  color: white;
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
  display: flex;
  gap: 10px;
}
</style>
