package com.shdc.UserService.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 反馈中心对象 tb_feedbacks
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
public class Feedback extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 反馈id */
    private Long fdId;

    /** 反馈类型 */
    @Excel(name = "反馈类型")
    private Long fbType;

    /** 反馈内容 */
    @Excel(name = "反馈内容")
    private String fbContent;

    /** 反馈图片 */
    @Excel(name = "反馈图片")
    private String image;

    /** 处理状态 */
    @Excel(name = "处理状态")
    private Long fbStatus;

    /** 处理结果说明 */
    @Excel(name = "处理结果说明")
    private String fbResult;

    /** 提交时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "提交时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date submitTime;

    /** 处理时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "处理时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date resolveTime;

    public void setFdId(Long fdId) 
    {
        this.fdId = fdId;
    }

    public Long getFdId() 
    {
        return fdId;
    }

    public void setFbType(Long fbType) 
    {
        this.fbType = fbType;
    }

    public Long getFbType() 
    {
        return fbType;
    }

    public void setFbContent(String fbContent) 
    {
        this.fbContent = fbContent;
    }

    public String getFbContent() 
    {
        return fbContent;
    }

    public void setImage(String image) 
    {
        this.image = image;
    }

    public String getImage() 
    {
        return image;
    }

    public void setFbStatus(Long fbStatus) 
    {
        this.fbStatus = fbStatus;
    }

    public Long getFbStatus() 
    {
        return fbStatus;
    }

    public void setFbResult(String fbResult) 
    {
        this.fbResult = fbResult;
    }

    public String getFbResult() 
    {
        return fbResult;
    }

    public void setSubmitTime(Date submitTime) 
    {
        this.submitTime = submitTime;
    }

    public Date getSubmitTime() 
    {
        return submitTime;
    }

    public void setResolveTime(Date resolveTime) 
    {
        this.resolveTime = resolveTime;
    }

    public Date getResolveTime() 
    {
        return resolveTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("fdId", getFdId())
            .append("fbType", getFbType())
            .append("fbContent", getFbContent())
            .append("image", getImage())
            .append("fbStatus", getFbStatus())
            .append("fbResult", getFbResult())
            .append("submitTime", getSubmitTime())
            .append("resolveTime", getResolveTime())
            .toString();
    }
}
