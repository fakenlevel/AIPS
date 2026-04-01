package com.shdc.policy.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 政策查询对象 policy
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
public class Policy extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 政策编号自增 */
    private Long policyId;

    /** 政策名称 */
    @Excel(name = "政策名称")
    private String name;

    /** 发布部门 */
    @Excel(name = "发布部门")
    private String sector;

    /** 颁布时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "颁布时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date launchTime;

    /** 政策内容 */
    @Excel(name = "政策内容")
    private String content;

    public void setPolicyId(Long policyId) 
    {
        this.policyId = policyId;
    }

    public Long getPolicyId() 
    {
        return policyId;
    }

    public void setName(String name) 
    {
        this.name = name;
    }

    public String getName() 
    {
        return name;
    }

    public void setSector(String sector) 
    {
        this.sector = sector;
    }

    public String getSector() 
    {
        return sector;
    }

    public void setLaunchTime(Date launchTime) 
    {
        this.launchTime = launchTime;
    }

    public Date getLaunchTime() 
    {
        return launchTime;
    }

    public void setContent(String content) 
    {
        this.content = content;
    }

    public String getContent() 
    {
        return content;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("policyId", getPolicyId())
            .append("name", getName())
            .append("sector", getSector())
            .append("launchTime", getLaunchTime())
            .append("content", getContent())
            .toString();
    }
}
