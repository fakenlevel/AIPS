package com.shdc.system.controller;

import com.alibaba.dashscope.aigc.generation.Generation;
import com.alibaba.dashscope.aigc.generation.GenerationOutput;
import com.alibaba.dashscope.aigc.generation.GenerationParam;
import com.alibaba.dashscope.aigc.generation.GenerationResult;
import com.alibaba.dashscope.common.Message;
import com.alibaba.dashscope.common.Role;
import com.alibaba.dashscope.exception.ApiException;
import com.alibaba.dashscope.exception.InputRequiredException;
import com.alibaba.dashscope.exception.NoApiKeyException;

import com.shdc.common.core.controller.BaseController;

import com.shdc.system.domain.MedicalRecord;
import com.shdc.system.service.IMedicalRecordService;
import jakarta.annotation.security.PermitAll;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@RestController
@RequestMapping("/system/record/ai")
@PermitAll
public class QwenAIController extends BaseController {

    private static final Logger logger = LoggerFactory.getLogger(QwenAIController.class);
    @Autowired
    private IMedicalRecordService medicalRecordService;

    @CrossOrigin
    @GetMapping("/chat")
    public String getAnswer(@RequestParam(value = "message", defaultValue = "你好") String message) {
        try {
            //1. 解析消息，提取病历ID
            String recordId = extractRecordIdFromMessage(message);
            String question = extractQuestionFromMessage(message);

            //2. 根据病历ID从数据库获取完整病历信息
            MedicalRecord medicalRecord= null;
            if(recordId!=null){
                medicalRecord = medicalRecordService.selectMedicalRecordByRecordId(Long.parseLong(recordId));
            }

            //3. 构建完整的提示信息
            String fullPrompt = constructFullPrompt(medicalRecord, question);
            Generation gen = new Generation();
            Message systemMsg = Message.builder()
                    .role(Role.SYSTEM.getValue())
                    .content("你是一名智能医疗助手，你将会根据我给出的病历数据进行分析")
                    .build();
            Message userMsg = Message.builder()
                    .role(Role.USER.getValue())
                    .content(fullPrompt)
                    .build();

            GenerationParam param = GenerationParam.builder()
                    .apiKey(System.getenv("DASHSCOPE_API_KEY"))
                    .model("qwen-plus")
                    .messages(Arrays.asList(systemMsg, userMsg))
                    .resultFormat(GenerationParam.ResultFormat.MESSAGE)
                    .build();

            GenerationResult result = gen.call(param);

            // 提取响应内容
            if (result != null && result.getOutput() != null && result.getOutput().getChoices() != null) {
                List<GenerationOutput.Choice> choices = result.getOutput().getChoices();
                if (!choices.isEmpty()) {
                    Message responseMessage = choices.get(0).getMessage();
                    if (responseMessage != null && responseMessage.getContent() != null) {
                        return responseMessage.getContent();
                    }
                }
            }
            return "无响应内容";
        } catch (ApiException | NoApiKeyException | InputRequiredException e) {
            logger.error("调用模型失败", e);
            return "Error: " + e.getMessage();
        } catch (Exception e) {
            logger.error("未知错误", e);
            return "Error: " + e.getMessage();
        }
    }

    // 从消息中提取病历ID的辅助方法
    private String extractRecordIdFromMessage(String message) {
        if (message == null) return null;

        // 匹配"病历ID：数字"的模式
        Pattern pattern = Pattern.compile("病历ID：(\\d+)");
        Matcher matcher = pattern.matcher(message);
        if (matcher.find()) {
            return matcher.group(1);
        }
        return null;
    }

    // 从消息中提取问题的辅助方法
    private String extractQuestionFromMessage(String message) {
        if (message == null) return "你好";

        // 匹配"问题："后面的内容
        Pattern pattern = Pattern.compile("问题：(.*)");
        Matcher matcher = pattern.matcher(message);

        if (matcher.find()) {
            return matcher.group(1);
        }
        return message; // 如果没有找到特定格式，则返回整个消息
    }

    // 构造完整提示信息的辅助方法
    private String constructFullPrompt(MedicalRecord record, String question) {
        if (record == null) {
            return question;
        }
        StringBuilder prompt = new StringBuilder();
        prompt.append("病历ID：").append(record.getRecordId()).append("\n");
        prompt.append("患者姓名：").append(record.getPatientName()).append("\n");
        prompt.append("医生姓名：").append(record.getDoctorName()).append("\n");
        prompt.append("科室名称：").append(record.getDeptName()).append("\n");
        prompt.append("就诊日期：").append(record.getVisitDate()).append("\n");
        prompt.append("病历标题：").append(record.getRecordTitle()).append("\n");
        prompt.append("诊断结果：").append(record.getDiagnosis()).append("\n");
        prompt.append("治疗方案：").append(record.getTreatment()).append("\n");
        prompt.append("处方信息：").append(record.getPrescription()).append("\n");
        prompt.append("病历内容：").append(record.getRecordContent()).append("\n");
        prompt.append("问题：").append(question);

        return prompt.toString();
    }
}
