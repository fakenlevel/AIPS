package com.shdc.consult.domain;

import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;
import java.util.Date;

/**
 * 咨询表对象 consultation_table
 *
 * @author ruoyi
 * @date 2025-01-15
 */
public class ConsultationTable extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 咨询编号自增ID */
    private Long consultId;

    /** 咨询者ID */
    @Excel(name = "咨询者ID")
    private Long consultUser;

    /** 回答者ID */
    @Excel(name = "回答者ID")
    private Long consultant;

    /** 咨询时间 */
    @Excel(name = "咨询时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date askTime;

    /** 咨询内容 */
    @Excel(name = "咨询内容")
    private String consultationContent;

    /** 回答时间 */
    @Excel(name = "回答时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date answerTime;

    /** 回答内容 */
    @Excel(name = "回答内容")
    private String advice;

    /** 咨询状态 */
    @Excel(name = "咨询状态")
    private String status;

    public void setConsultId(Long consultId)
    {
        this.consultId = consultId;
    }

    public Long getConsultId()
    {
        return consultId;
    }

    public void setConsultUser(Long consultUser)
    {
        this.consultUser = consultUser;
    }

    public Long getConsultUser()
    {
        return consultUser;
    }

    public void setConsultant(Long consultant)
    {
        this.consultant = consultant;
    }

    public Long getConsultant()
    {
        return consultant;
    }

    public void setAskTime(Date askTime)
    {
        this.askTime = askTime;
    }

    public Date getAskTime()
    {
        return askTime;
    }

    public void setConsultationContent(String consultationContent)
    {
        this.consultationContent = consultationContent;
    }

    public String getConsultationContent()
    {
        return consultationContent;
    }

    public void setAnswerTime(Date answerTime)
    {
        this.answerTime = answerTime;
    }

    public Date getAnswerTime()
    {
        return answerTime;
    }

    public void setAdvice(String advice)
    {
        this.advice = advice;
    }

    public String getAdvice()
    {
        return advice;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getStatus()
    {
        return status;
    }
}
