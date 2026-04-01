package com.shdc.qa.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 问答对象 qa
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
public class Qa extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 问题自增ID */
    private Long qaId;

    /** 问题内容 */
    @Excel(name = "问题内容")
    private String questions;

    /** 回答 */
    @Excel(name = "回答")
    private String answers;

    public void setQaId(Long qaId) 
    {
        this.qaId = qaId;
    }

    public Long getQaId() 
    {
        return qaId;
    }

    public void setQuestions(String questions) 
    {
        this.questions = questions;
    }

    public String getQuestions() 
    {
        return questions;
    }

    public void setAnswers(String answers) 
    {
        this.answers = answers;
    }

    public String getAnswers() 
    {
        return answers;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("qaId", getQaId())
            .append("questions", getQuestions())
            .append("answers", getAnswers())
            .toString();
    }
}
