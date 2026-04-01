<template>
  <div class="ai-customer-service">
    <div class="chat-toggle" @click="toggleChat" v-if="!showChat">
      <span>💬</span>
      <span>AI客服</span>
    </div>
    
    <div class="chat-window" v-if="showChat">
      <div class="chat-header">
        <h3>AI 智能客服</h3>
        <button class="close-btn" @click="toggleChat">×</button>
      </div>
      
      <div class="chat-messages" ref="messagesContainer">
        <div 
          v-for="(message, index) in messages" 
          :key="index" 
          :class="['message', message.role]"
        >
          <div class="message-content">
            <div class="avatar">
              <span v-if="message.role === 'user'">👤</span>
              <span v-else>🤖</span>
            </div>
            <div class="text">
              <div v-if="message.role === 'assistant' && message.isLoading">
                <div class="typing-indicator">
                  <span></span>
                  <span></span>
                  <span></span>
                </div>
              </div>
              <div v-else>
                {{ message.content }}
              </div>
            </div>
          </div>
        </div>
      </div>
      
      <div class="chat-input">
        <textarea
          v-model="inputMessage"
          placeholder="请输入您的问题..."
          @keydown.enter.exact.prevent="sendMessage"
          :disabled="isSending"
        ></textarea>
        <button 
          @click="sendMessage" 
          :disabled="!inputMessage.trim() || isSending"
          class="send-button"
        >
          {{ isSending ? '发送中...' : '发送' }}
        </button>
      </div>
      
      <div v-if="tokenUsage" class="usage-info">
        Token 使用量: {{ tokenUsage }}
      </div>
    </div>
  </div>
</template>

<script>
import { ref, onMounted, nextTick } from 'vue'

export default {
  name: 'AICustomerService',
  props: {
    apiUrl: {
      type: String,
      default: 'http://localhost:5001/api/chat'
    }
  },
  setup(props) {
    const showChat = ref(false)
    const messages = ref([])
    const inputMessage = ref('')
    const isSending = ref(false)
    const messagesContainer = ref(null)
    const tokenUsage = ref(null)
    
    // 切换聊天窗口显示状态
    const toggleChat = () => {
      showChat.value = !showChat.value
      if (showChat.value) {
        nextTick(() => {
          if (messages.value.length === 0) {
            initWelcomeMessage()
          }
          scrollToBottom()
        })
      }
    }
    
    // 发送消息
    const sendMessage = async () => {
      if (!inputMessage.value.trim() || isSending.value) return
      
      const question = inputMessage.value.trim()
      
      // 添加用户消息到界面
      messages.value.push({
        role: 'user',
        content: question
      })
      
      // 清空输入框
      inputMessage.value = ''
      
      // 添加AI助手的加载状态消息
      messages.value.push({
        role: 'assistant',
        content: '',
        isLoading: true
      })
      
      // 滚动到底部
      scrollToBottom()
      
      try {
        isSending.value = true
        tokenUsage.value = null
        
        // 发起请求
        const response = await fetch(props.apiUrl, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify({ question })
        })
        
        if (!response.body) {
          throw new Error('ReadableStream not supported')
        }
        
        const reader = response.body.getReader()
        const decoder = new TextDecoder()
        
        let assistantMessageIndex = messages.value.length - 1
        let accumulatedContent = ''
        
        try {
          while (true) {
            const { done, value } = await reader.read()
            
            if (done) {
              // 确保最后一条消息不是加载状态
              if (messages.value[assistantMessageIndex].isLoading) {
                messages.value[assistantMessageIndex].isLoading = false
                if (!accumulatedContent) {
                  messages.value[assistantMessageIndex].content = '对话已完成'
                }
              }
              break
            }
            
            const chunk = decoder.decode(value, { stream: true })
            const lines = chunk.split('\n\n')
            
            for (const line of lines) {
              if (line.startsWith('data: ')) {
                try {
                  const data = JSON.parse(line.slice(6))
                  
                  if (data.type === 'message') {
                    // 更新AI助手消息
                    accumulatedContent += data.content
                    messages.value[assistantMessageIndex].content = accumulatedContent
                    messages.value[assistantMessageIndex].isLoading = false
                    scrollToBottom()
                  } else if (data.type === 'completed') {
                    // 显示token使用情况
                    tokenUsage.value = data.usage.token_count
                  } else if (data.type === 'end') {
                    // 对话结束，不需要特殊处理
                  } else if (data.type === 'error') {
                    // 处理错误
                    messages.value[assistantMessageIndex].content = `错误: ${data.content}`
                    messages.value[assistantMessageIndex].isLoading = false
                  }
                } catch (e) {
                  console.warn('解析数据时出错:', e)
                }
              }
            }
          }
        } finally {
          reader.releaseLock()
        }
      } catch (error) {
        console.error('发送消息时出错:', error)
        // 显示错误信息
        const assistantMessageIndex = messages.value.length - 1
        messages.value[assistantMessageIndex].content = `抱歉，发送消息时出现错误: ${error.message}`
        messages.value[assistantMessageIndex].isLoading = false
      } finally {
        isSending.value = false
        scrollToBottom()
      }
    }
    
    // 滚动到底部
    const scrollToBottom = () => {
      nextTick(() => {
        if (messagesContainer.value) {
          messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
        }
      })
    }
    
    // 初始化欢迎消息
    const initWelcomeMessage = () => {
      messages.value.push({
        role: 'assistant',
        content: '您好！我是AI智能客服，有什么我可以帮您的吗？'
      })
    }
    
    return {
      showChat,
      messages,
      inputMessage,
      isSending,
      messagesContainer,
      tokenUsage,
      toggleChat,
      sendMessage
    }
  }
}
</script>

<style scoped>
.ai-customer-service {
  position: fixed;
  bottom: 20px;
  right: 20px;
  z-index: 1000;
}

.chat-toggle {
  background-color: #4a6fa5;
  color: white;
  border: none;
  border-radius: 30px;
  padding: 12px 20px;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  transition: all 0.3s ease;
}

.chat-toggle:hover {
  background-color: #3a5a80;
  transform: translateY(-2px);
}

.chat-window {
  width: 400px;
  height: 600px;
  background-color: white;
  border-radius: 10px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.chat-header {
  padding: 15px 20px;
  background-color: #4a6fa5;
  color: white;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.chat-header h3 {
  margin: 0;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 24px;
  cursor: pointer;
  padding: 0;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.chat-messages {
  flex: 1;
  padding: 15px;
  overflow-y: auto;
  display: flex;
  flex-direction: column;
  gap: 12px;
  background-color: #f9f9f9;
}

.message {
  display: flex;
  max-width: 85%;
}

.message.user {
  align-self: flex-end;
}

.message.assistant {
  align-self: flex-start;
}

.message-content {
  display: flex;
  gap: 10px;
}

.avatar {
  font-size: 20px;
  align-self: flex-start;
}

.text {
  padding: 10px 14px;
  border-radius: 18px;
  line-height: 1.4;
  font-size: 14px;
}

.message.user .text {
  background-color: #4a6fa5;
  color: white;
  border-bottom-right-radius: 4px;
}

.message.assistant .text {
  background-color: #e9e9e9;
  color: #333;
  border-bottom-left-radius: 4px;
}

.chat-input {
  display: flex;
  padding: 15px;
  border-top: 1px solid #eee;
  gap: 10px;
  background-color: white;
}

.chat-input textarea {
  flex: 1;
  padding: 10px 12px;
  border: 1px solid #ddd;
  border-radius: 20px;
  resize: none;
  height: 50px;
  font-family: inherit;
  font-size: 14px;
}

.chat-input textarea:focus {
  outline: none;
  border-color: #4a6fa5;
}

.send-button {
  padding: 10px 16px;
  background-color: #4a6fa5;
  color: white;
  border: none;
  border-radius: 20px;
  cursor: pointer;
  font-weight: bold;
  font-size: 14px;
}

.send-button:hover:not(:disabled) {
  background-color: #3a5a80;
}

.send-button:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}

.usage-info {
  padding: 8px 15px;
  text-align: center;
  font-size: 12px;
  color: #666;
  border-top: 1px solid #eee;
  background-color: white;
}

.typing-indicator {
  display: flex;
  align-items: center;
  gap: 4px;
}

.typing-indicator span {
  width: 6px;
  height: 6px;
  background-color: #999;
  border-radius: 50%;
  display: inline-block;
  animation: typing 1.4s infinite ease-in-out;
}

.typing-indicator span:nth-child(1) {
  animation-delay: 0s;
}

.typing-indicator span:nth-child(2) {
  animation-delay: 0.2s;
}

.typing-indicator span:nth-child(3) {
  animation-delay: 0.4s;
}

@keyframes typing {
  0%, 60%, 100% {
    transform: translateY(0);
  }
  30% {
    transform: translateY(-3px);
  }
}

/* 滚动条样式 */
.chat-messages::-webkit-scrollbar {
  width: 6px;
}

.chat-messages::-webkit-scrollbar-track {
  background: #f1f1f1;
}

.chat-messages::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.chat-messages::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .chat-window {
    width: calc(100vw - 40px);
    height: calc(100vh - 40px);
    position: fixed;
    top: 20px;
    left: 20px;
  }
}
</style>
