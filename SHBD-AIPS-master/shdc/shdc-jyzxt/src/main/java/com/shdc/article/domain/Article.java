package com.shdc.article.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 文章发布对象 article
 * 
 * @author ruoyi
 * @date 2025-05-25
 */
public class Article extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 文章表自增ID */
    private Long articleId;

    /** 文章标题 */
    @Excel(name = "文章标题")
    private String title;

    /** 文章作者 */
    @Excel(name = "文章作者")
    private String author;

    /** 文章上传时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "文章上传时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date uploadTime;

    /** 文章内容 */
    @Excel(name = "文章内容")
    private String content;

    /** 关键词 */
    @Excel(name = "关键词")
    private String keywords;

    /** 下载次数 */
    @Excel(name = "下载次数")
    private Long articleDownloadTime;

    public void setArticleId(Long articleId) 
    {
        this.articleId = articleId;
    }

    public Long getArticleId() 
    {
        return articleId;
    }

    public void setTitle(String title) 
    {
        this.title = title;
    }

    public String getTitle() 
    {
        return title;
    }

    public void setAuthor(String author) 
    {
        this.author = author;
    }

    public String getAuthor() 
    {
        return author;
    }

    public void setUploadTime(Date uploadTime) 
    {
        this.uploadTime = uploadTime;
    }

    public Date getUploadTime() 
    {
        return uploadTime;
    }

    public void setContent(String content) 
    {
        this.content = content;
    }

    public String getContent() 
    {
        return content;
    }

    public void setKeywords(String keywords) 
    {
        this.keywords = keywords;
    }

    public String getKeywords() 
    {
        return keywords;
    }

    public void setArticleDownloadTime(Long articleDownloadTime) 
    {
        this.articleDownloadTime = articleDownloadTime;
    }

    public Long getArticleDownloadTime() 
    {
        return articleDownloadTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("articleId", getArticleId())
            .append("title", getTitle())
            .append("author", getAuthor())
            .append("uploadTime", getUploadTime())
            .append("content", getContent())
            .append("keywords", getKeywords())
            .append("articleDownloadTime", getArticleDownloadTime())
            .toString();
    }
}
