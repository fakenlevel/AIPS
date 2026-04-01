package com.shdc.news.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 新闻对象 news
 * 
 * @author ruoyi
 * @date 2025-07-15
 */
public class News extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 新闻表自增ID */
    private Long newsId;

    /** 新闻标题 */
    @Excel(name = "新闻标题")
    private String newsTitle;

    /** 新闻作者 */
    @Excel(name = "新闻作者")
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

    /** 文章内容 */
    @Excel(name = "文章内容")
    private String context;

    /** 封面图路径（如 /uploads/news/123.jpg） */
    @Excel(name = "封面图路径", readConverterExp = "如=,/=uploads/news/123.jpg")
    private String image;

    /** 内容分区 */
    @Excel(name = "内容分区")
    private Long area;

    public void setNewsId(Long newsId) 
    {
        this.newsId = newsId;
    }

    public Long getNewsId() 
    {
        return newsId;
    }

    public void setNewsTitle(String newsTitle) 
    {
        this.newsTitle = newsTitle;
    }

    public String getNewsTitle() 
    {
        return newsTitle;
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

    public void setImage(String image) 
    {
        this.image = image;
    }

    public String getImage() 
    {
        return image;
    }

    public void setArea(Long area) 
    {
        this.area = area;
    }

    public Long getArea() 
    {
        return area;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("newsId", getNewsId())
            .append("newsTitle", getNewsTitle())
            .append("author", getAuthor())
            .append("userId", getUserId())
            .append("username", getUsername())
            .append("time", getTime())
            .append("context", getContext())
            .append("image", getImage())
            .append("area", getArea())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
