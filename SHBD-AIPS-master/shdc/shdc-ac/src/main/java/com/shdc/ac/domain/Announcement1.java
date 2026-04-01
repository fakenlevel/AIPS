package com.shdc.ac.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.util.Date;

/**
 * 公告信息对象 announcement
 * 
 * @author kehan
 * @date 2025-05-24
 */
public class Announcement1 extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 公告表自增ID */
    private Long acId;

    /** 公告标题 */
    @Excel(name = "公告标题")
    private String acTitle;

    /** 公告来源 */
    @Excel(name = "公告来源")
    private String author;

    /** 用户ID */
    @Excel(name = "用户ID")
    private Long userId;

    /** 发布账号 */
    @Excel(name = "发布账号")
    private String username;

    /** 发布时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date time;

    /** 公告内容 */
    @Excel(name = "公告内容")
    private String context;

    public void setAcId(Long acId) 
    {
        this.acId = acId;
    }

    public Long getAcId() 
    {
        return acId;
    }

    public void setAcTitle(String acTitle) 
    {
        this.acTitle = acTitle;
    }

    public String getAcTitle() 
    {
        return acTitle;
    }

    public void setAuthor(String author) 
    {
        this.author = author;
    }

    public String getAuthor() 
    {
        return author;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setUsername(String username) 
    {
        this.username = username;
    }

    public String getUsername() 
    {
        return username;
    }

    public void setTime(Date time) 
    {
        this.time = time;
    }

    public Date getTime() 
    {
        return time;
    }

    public void setContext(String context) 
    {
        this.context = context;
    }

    public String getContext() 
    {
        return context;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("acId", getAcId())
            .append("acTitle", getAcTitle())
            .append("author", getAuthor())
            .append("userId", getUserId())
            .append("username", getUsername())
            .append("time", getTime())
            .append("context", getContext())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
