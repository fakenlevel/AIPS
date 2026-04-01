package com.shdc.video.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 视频发布对象 video
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
public class Video extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 视频表自增ID */
    private Long videoId;

    /** 视频标题 */
    @Excel(name = "视频标题")
    private String title;

    /** 视频来源 */
    @Excel(name = "视频来源")
    private String origin;

    /** 视频上传时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "视频上传时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date uploadTime;

    /** 视频链接 */
    @Excel(name = "视频链接")
    private String link;

    /** 关键词 */
    @Excel(name = "关键词")
    private String keywords;

    /** 下载次数 */
    @Excel(name = "下载次数")
    private Long videoDownloadTime;

    public void setVideoId(Long videoId) 
    {
        this.videoId = videoId;
    }

    public Long getVideoId() 
    {
        return videoId;
    }

    public void setTitle(String title) 
    {
        this.title = title;
    }

    public String getTitle() 
    {
        return title;
    }

    public void setOrigin(String origin) 
    {
        this.origin = origin;
    }

    public String getOrigin() 
    {
        return origin;
    }

    public void setUploadTime(Date uploadTime) 
    {
        this.uploadTime = uploadTime;
    }

    public Date getUploadTime() 
    {
        return uploadTime;
    }

    public void setLink(String link) 
    {
        this.link = link;
    }

    public String getLink() 
    {
        return link;
    }

    public void setKeywords(String keywords) 
    {
        this.keywords = keywords;
    }

    public String getKeywords() 
    {
        return keywords;
    }

    public void setVideoDownloadTime(Long videoDownloadTime) 
    {
        this.videoDownloadTime = videoDownloadTime;
    }

    public Long getVideoDownloadTime() 
    {
        return videoDownloadTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("videoId", getVideoId())
            .append("title", getTitle())
            .append("origin", getOrigin())
            .append("uploadTime", getUploadTime())
            .append("link", getLink())
            .append("keywords", getKeywords())
            .append("videoDownloadTime", getVideoDownloadTime())
            .toString();
    }
}
