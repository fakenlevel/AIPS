package com.shdc.tests.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 测试信息对象 tests
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
public class Tests extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 测试编号自增ID */
    private Long testId;

    /** 测试名称 */
    @Excel(name = "测试名称")
    private String name;

    /** 测试题目数量 */
    @Excel(name = "测试题目数量")
    private Long amount;

    /** 题目内容 */
    @Excel(name = "题目内容")
    private String questions;

    /** 题目答案 */
    private String testAnswers;

    public void setTestId(Long testId) 
    {
        this.testId = testId;
    }

    public Long getTestId() 
    {
        return testId;
    }

    public void setName(String name) 
    {
        this.name = name;
    }

    public String getName() 
    {
        return name;
    }

    public void setAmount(Long amount) 
    {
        this.amount = amount;
    }

    public Long getAmount() 
    {
        return amount;
    }

    public void setQuestions(String questions) 
    {
        this.questions = questions;
    }

    public String getQuestions() 
    {
        return questions;
    }

    public void setTestAnswers(String testAnswers) 
    {
        this.testAnswers = testAnswers;
    }

    public String getTestAnswers() 
    {
        return testAnswers;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("testId", getTestId())
            .append("name", getName())
            .append("amount", getAmount())
            .append("questions", getQuestions())
            .append("testAnswers", getTestAnswers())
            .append("createTime", getCreateTime())
            .toString();
    }
}
