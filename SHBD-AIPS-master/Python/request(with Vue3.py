
import os
import json
from flask import Flask, request, jsonify, Response, stream_with_context
from flask_cors import CORS
from cozepy import COZE_CN_BASE_URL
from cozepy import Coze, TokenAuth, Message, ChatEventType

# 初始化Flask应用
app = Flask(__name__)
CORS(app)  # 允许跨域请求

# Coze API配置
coze_api_token = 'pat_maDLd573wT0QZsdxNGNQlfOfmWj7JFl05GbzTbNI4UIMZ9Qnn0JLY6j7zPqGnTpy'
coze_api_base = COZE_CN_BASE_URL

# 初始化Coze客户端
coze = Coze(auth=TokenAuth(token=coze_api_token), base_url=coze_api_base)

# Bot配置
bot_id = '7526471278392705076'
user_id = '123456789'


@app.route('/api/chat', methods=['POST'])
def chat():
    """
    处理聊天请求的API端点
    """
    try:
        data = request.json
        user_question = data.get('question', '')

        if not user_question:
            return jsonify({'error': 'Question is required'}), 400

        # 返回流式响应
        return Response(stream_with_context(generate_response(user_question)),
                        content_type='text/event-stream',
                        headers={
                            'Connection': 'keep-alive',
                            'Cache-Control': 'no-cache'
                        })

    except Exception as e:
        return jsonify({'error': str(e)}), 500


def generate_response(user_question):
    """
    生成聊天响应的生成器函数
    """
    try:
        # 调用Coze API进行流式聊天
        for event in coze.chat.stream(
                bot_id=bot_id,
                user_id=user_id,
                additional_messages=[
                    Message.build_user_question_text(user_question),
                ],
        ):
            if event.event == ChatEventType.CONVERSATION_MESSAGE_DELTA:
                # 发送消息内容
                yield f"data: {json.dumps({'type': 'message', 'content': event.message.content})}\n\n"

            elif event.event == ChatEventType.CONVERSATION_CHAT_COMPLETED:
                # 发送使用情况统计
                usage = {
                    'token_count': event.chat.usage.token_count if event.chat.usage else 0
                }
                yield f"data: {json.dumps({'type': 'completed', 'usage': usage})}\n\n"

                # 添加结束标识
                yield f"data: {json.dumps({'type': 'end'})}\n\n"

    except Exception as e:
        yield f"data: {json.dumps({'type': 'error', 'content': str(e)})}\n\n"


@app.route('/health', methods=['GET'])
def health_check():
    """
    健康检查端点
    """
    return jsonify({'status': 'ok'})


if __name__ == '__main__':
    # 确保服务持续运行
    app.run(host='0.0.0.0', port=5001, debug=False, threaded=True)
