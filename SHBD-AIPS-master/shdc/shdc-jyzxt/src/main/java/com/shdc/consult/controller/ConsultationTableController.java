package com.shdc.consult.controller;

import com.shdc.consult.domain.ConsultationTable;
import com.shdc.consult.service.ConsultationTableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.concurrent.ConcurrentHashMap;

@RestController
@RequestMapping("/consult/consult")
@CrossOrigin(origins = "*") // 添加跨域支持
public class ConsultationTableController {

    @Autowired
    private ConsultationTableService consultationTableService;

    // 存储在线客服
    private static final Set<String> onlineServices = ConcurrentHashMap.newKeySet();

    // 存储用户消息队列
    private static final Map<String, List<Message>> userMessages = new ConcurrentHashMap<>();

    // 存储客服消息队列
    private static final Map<String, List<Message>> serviceMessages = new ConcurrentHashMap<>();

    /**
     * 查询咨询列表
     */
    @GetMapping("/list")
    public Map<String, Object> list(ConsultationTable consultationTable) {
        List<ConsultationTable> list = consultationTableService.selectConsultationTableList(consultationTable);
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("rows", list);
        result.put("total", list.size());
        return result;
    }

    /**
     * 获取咨询详细信息
     */
    @GetMapping("/{consultId}")
    public Map<String, Object> getInfo(@PathVariable("consultId") Long consultId) {
        ConsultationTable consultationTable = consultationTableService.selectConsultationTableById(consultId);
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("data", consultationTable);
        return result;
    }

    /**
     * 新增咨询
     */
    @PostMapping
    public Map<String, Object> add(@RequestBody ConsultationTable consultationTable) {
        int rows = consultationTableService.insertConsultationTable(consultationTable);
        Map<String, Object> result = new HashMap<>();
        if (rows > 0) {
            result.put("code", 0);
            result.put("msg", "操作成功");
        } else {
            result.put("code", 500);
            result.put("msg", "操作失败");
        }
        return result;
    }

    /**
     * 修改咨询（用于客服回复）
     */
    @PutMapping
    public Map<String, Object> edit(@RequestBody ConsultationTable consultationTable) {
        int rows = consultationTableService.updateConsultationTable(consultationTable);
        Map<String, Object> result = new HashMap<>();
        if (rows > 0) {
            result.put("code", 0);
            result.put("msg", "操作成功");

            // 如果有回复内容，将回复发送给用户
            if (consultationTable.getAdvice() != null && !consultationTable.getAdvice().trim().isEmpty()) {
                Message replyMessage = new Message();
                replyMessage.setType("service");
                replyMessage.setFrom("service");
                replyMessage.setTo(String.valueOf(consultationTable.getConsultUser()));
                replyMessage.setContent(consultationTable.getAdvice());
                replyMessage.setTime(new Date());

                userMessages.computeIfAbsent(replyMessage.getTo(), k -> new ArrayList<>()).add(replyMessage);
            }
        } else {
            result.put("code", 500);
            result.put("msg", "操作失败");
        }
        return result;
    }

    /**
     * 删除咨询
     */
    @DeleteMapping("/{consultId}")
    public Map<String, Object> remove(@PathVariable Long consultId) {
        int rows = consultationTableService.deleteConsultationTableById(consultId);
        Map<String, Object> result = new HashMap<>();
        if (rows > 0) {
            result.put("code", 0);
            result.put("msg", "操作成功");
        } else {
            result.put("code", 500);
            result.put("msg", "操作失败");
        }
        return result;
    }

    /**
     * 用户上线
     */
    @PostMapping("/user/online/{userId}")
    public Map<String, Object> userOnline(@PathVariable String userId) {
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "用户上线成功");
        return result;
    }

    /**
     * 客服上线
     */
    @PostMapping("/service/online/{serviceId}")
    public Map<String, Object> serviceOnline(@PathVariable String serviceId) {
        onlineServices.add(serviceId);
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "客服上线成功");
        System.out.println("客服上线: " + serviceId + ", 当前在线客服数: " + onlineServices.size());
        return result;
    }

    /**
     * 用户下线
     */
    @PostMapping("/user/offline/{userId}")
    public Map<String, Object> userOffline(@PathVariable String userId) {
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "用户下线成功");
        return result;
    }

    /**
     * 客服下线
     */
    @PostMapping("/service/offline/{serviceId}")
    public Map<String, Object> serviceOffline(@PathVariable String serviceId) {
        onlineServices.remove(serviceId);
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "客服下线成功");
        System.out.println("客服下线: " + serviceId + ", 当前在线客服数: " + onlineServices.size());
        return result;
    }

    /**
     * 发送消息
     */
    @PostMapping("/send-message")
    public Map<String, Object> sendMessage(@RequestBody Message message) {
        message.setTime(new Date());

        try {
            // 如果是用户发送给客服的消息
            if ("user".equals(message.getType())) {
                // 保存到数据库（如果是咨询消息）
                if (message.getContent() != null && !message.getContent().trim().isEmpty()) {
                    ConsultationTable consultation = new ConsultationTable();
                    consultation.setConsultUser(Long.valueOf(message.getFrom()));
                    consultation.setConsultationContent(message.getContent());
                    consultation.setAskTime(new Date());
                    consultation.setStatus("pending");
                    consultationTableService.insertConsultationTable(consultation);
                }

                // 将消息添加到客服消息队列
                serviceMessages.computeIfAbsent("service", k -> new ArrayList<>()).add(message);
                System.out.println("用户消息已添加到队列: " + message.getContent());
            }
            // 如果是客服发送给用户的消息
            else if ("service".equals(message.getType())) {
                // 更新数据库中的咨询记录
                // 这里可以根据实际需求实现

                // 将消息添加到用户消息队列
                userMessages.computeIfAbsent(message.getTo(), k -> new ArrayList<>()).add(message);
                System.out.println("客服消息已添加到队列: " + message.getContent());
            }

            Map<String, Object> result = new HashMap<>();
            result.put("code", 0);
            result.put("msg", "发送成功");
            return result;
        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> result = new HashMap<>();
            result.put("code", 500);
            result.put("msg", "发送失败: " + e.getMessage());
            return result;
        }
    }

    /**
     * 用户轮询获取新消息
     */
    @GetMapping("/user/poll-messages/{userId}")
    public Map<String, Object> userPollMessages(@PathVariable String userId) {
        List<Message> messages = userMessages.getOrDefault(userId, new ArrayList<>());
        userMessages.put(userId, new ArrayList<>()); // 清空已获取的消息

        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("messages", messages);
        System.out.println("用户 " + userId + " 获取到 " + messages.size() + " 条消息");
        return result;
    }

    /**
     * 客服轮询获取新消息
     */
    @GetMapping("/service/poll-messages")
    public Map<String, Object> servicePollMessages() {
        List<Message> messages = serviceMessages.getOrDefault("service", new ArrayList<>());
        serviceMessages.put("service", new ArrayList<>()); // 清空已获取的消息

        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("messages", messages);
        System.out.println("客服获取到 " + messages.size() + " 条消息");
        return result;
    }

    /**
     * 检查客服在线状态
     */
    @GetMapping("/online-status")
    public Map<String, Object> getOnlineStatus() {
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("online", !onlineServices.isEmpty());
        result.put("count", onlineServices.size());
        System.out.println("检查在线状态: online=" + !onlineServices.isEmpty() + ", count=" + onlineServices.size());
        return result;
    }

    // 消息类
    public static class Message {
        private String type;      // 消息类型：user(用户), service(客服)
        private String from;      // 发送者ID
        private String to;        // 接收者ID
        private String content;   // 消息内容
        private Date time;        // 发送时间

        public Message() {
            this.time = new Date();
        }

        // Getters and Setters
        public String getType() {
            return type;
        }

        public void setType(String type) {
            this.type = type;
        }

        public String getFrom() {
            return from;
        }

        public void setFrom(String from) {
            this.from = from;
        }

        public String getTo() {
            return to;
        }

        public void setTo(String to) {
            this.to = to;
        }

        public String getContent() {
            return content;
        }

        public void setContent(String content) {
            this.content = content;
        }

        public Date getTime() {
            return time;
        }

        public void setTime(Date time) {
            this.time = time;
        }

        @Override
        public String toString() {
            return "Message{" +
                    "type='" + type + '\'' +
                    ", from='" + from + '\'' +
                    ", to='" + to + '\'' +
                    ", content='" + content + '\'' +
                    ", time=" + time +
                    '}';
        }
    }
}
