package com.shdc.notice.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.util.Date;

/**
 * 通知编辑与管理对象 sys_notices
 * 
 * @author kehan
 * @date 2025-05-21
 */
public class Notices extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 通知表自增ID */
    private Long noticeId;

    /** 通知标题 */
    @Excel(name = "通知标题")
    private String noticeTitle;

    /** 通知来源 */
    @Excel(name = "通知来源")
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

    /** 通知内容 */
    @Excel(name = "通知内容")
    private String context;

    /** 紧急程度 */
    @Excel(name = "紧急程度")
    private Long urgent;

    public void setNoticeId(Long noticeId) 
    {
        this.noticeId = noticeId;
    }

    public Long getNoticeId() 
    {
        return noticeId;
    }

    public void setNoticeTitle(String noticeTitle) 
    {
        this.noticeTitle = noticeTitle;
    }

    public String getNoticeTitle() 
    {
        return noticeTitle;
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

    public void setUrgent(Long urgent) 
    {
        this.urgent = urgent;
    }

    public Long getUrgent() 
    {
        return urgent;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("noticeId", getNoticeId())
            .append("noticeTitle", getNoticeTitle())
            .append("author", getAuthor())
            .append("userId", getUserId())
            .append("username", getUsername())
            .append("time", getTime())
            .append("context", getContext())
            .append("updateTime", getUpdateTime())
            .append("urgent", getUrgent())
            .toString();
    }
}
