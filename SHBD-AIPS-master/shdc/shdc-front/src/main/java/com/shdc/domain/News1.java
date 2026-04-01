package com.shdc.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 新闻表
 * @TableName news
 */
@TableName(value ="news")
@Data
public class News1 {
    /**
     * 新闻表自增ID
     */
    @TableId(value = "news_id", type = IdType.AUTO)
    private Long newsId;

    /**
     * 新闻标题
     */
    @TableField(value = "news_title")
    private String newsTitle;

    /**
     * 新闻作者
     */
    @TableField(value = "author")
    private String author;

    /**
     * 用户ID
     */
    @TableField(value = "user_id")
    private Long userId;

    /**
     * 发布账号
     */
    @TableField(value = "username")
    private String username;

    /**
     * 发布时间
     */
    @TableField(value = "time")
    private Date time;

    /**
     * 文章内容
     */
    @TableField(value = "context")
    private String context;

    /**
     * 封面图路径（如 /uploads/news/123.jpg）
     */
    @TableField(value = "image")
    private String image;

    /**
     * 内容分区
     */
    @TableField(value = "area")
    private Integer area;

    /**
     * 更新时间
     */
    @TableField(value = "update_time")
    private Date updateTime;

    /**
     * 新闻表自增ID
     */
    public Long getNewsId() {
        return newsId;
    }

    /**
     * 新闻表自增ID
     */
    public void setNewsId(Long newsId) {
        this.newsId = newsId;
    }

    /**
     * 新闻标题
     */
    public String getNewsTitle() {
        return newsTitle;
    }

    /**
     * 新闻标题
     */
    public void setNewsTitle(String newsTitle) {
        this.newsTitle = newsTitle;
    }

    /**
     * 新闻作者
     */
    public String getAuthor() {
        return author;
    }

    /**
     * 新闻作者
     */
    public void setAuthor(String author) {
        this.author = author;
    }

    /**
     * 用户ID
     */
    public Long getUserId() {
        return userId;
    }

    /**
     * 用户ID
     */
    public void setUserId(Long userId) {
        this.userId = userId;
    }

    /**
     * 发布账号
     */
    public String getUsername() {
        return username;
    }

    /**
     * 发布账号
     */
    public void setUsername(String username) {
        this.username = username;
    }

    /**
     * 发布时间
     */
    public Date getTime() {
        return time;
    }

    /**
     * 发布时间
     */
    public void setTime(Date time) {
        this.time = time;
    }

    /**
     * 文章内容
     */
    public String getContext() {
        return context;
    }

    /**
     * 文章内容
     */
    public void setContext(String context) {
        this.context = context;
    }

    /**
     * 封面图路径（如 /uploads/news/123.jpg）
     */
    public String getImage() {
        return image;
    }

    /**
     * 封面图路径（如 /uploads/news/123.jpg）
     */
    public void setImage(String image) {
        this.image = image;
    }

    /**
     * 内容分区
     */
    public Integer getArea() {
        return area;
    }

    /**
     * 内容分区
     */
    public void setArea(Integer area) {
        this.area = area;
    }

    /**
     * 更新时间
     */
    public Date getUpdateTime() {
        return updateTime;
    }

    /**
     * 更新时间
     */
    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    @Override
    public boolean equals(Object that) {
        if (this == that) {
            return true;
        }
        if (that == null) {
            return false;
        }
        if (getClass() != that.getClass()) {
            return false;
        }
        News1 other = (News1) that;
        return (this.getNewsId() == null ? other.getNewsId() == null : this.getNewsId().equals(other.getNewsId()))
            && (this.getNewsTitle() == null ? other.getNewsTitle() == null : this.getNewsTitle().equals(other.getNewsTitle()))
            && (this.getAuthor() == null ? other.getAuthor() == null : this.getAuthor().equals(other.getAuthor()))
            && (this.getUserId() == null ? other.getUserId() == null : this.getUserId().equals(other.getUserId()))
            && (this.getUsername() == null ? other.getUsername() == null : this.getUsername().equals(other.getUsername()))
            && (this.getTime() == null ? other.getTime() == null : this.getTime().equals(other.getTime()))
            && (this.getContext() == null ? other.getContext() == null : this.getContext().equals(other.getContext()))
            && (this.getImage() == null ? other.getImage() == null : this.getImage().equals(other.getImage()))
            && (this.getArea() == null ? other.getArea() == null : this.getArea().equals(other.getArea()))
            && (this.getUpdateTime() == null ? other.getUpdateTime() == null : this.getUpdateTime().equals(other.getUpdateTime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getNewsId() == null) ? 0 : getNewsId().hashCode());
        result = prime * result + ((getNewsTitle() == null) ? 0 : getNewsTitle().hashCode());
        result = prime * result + ((getAuthor() == null) ? 0 : getAuthor().hashCode());
        result = prime * result + ((getUserId() == null) ? 0 : getUserId().hashCode());
        result = prime * result + ((getUsername() == null) ? 0 : getUsername().hashCode());
        result = prime * result + ((getTime() == null) ? 0 : getTime().hashCode());
        result = prime * result + ((getContext() == null) ? 0 : getContext().hashCode());
        result = prime * result + ((getImage() == null) ? 0 : getImage().hashCode());
        result = prime * result + ((getArea() == null) ? 0 : getArea().hashCode());
        result = prime * result + ((getUpdateTime() == null) ? 0 : getUpdateTime().hashCode());
        return result;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", newsId=").append(newsId);
        sb.append(", newsTitle=").append(newsTitle);
        sb.append(", author=").append(author);
        sb.append(", userId=").append(userId);
        sb.append(", username=").append(username);
        sb.append(", time=").append(time);
        sb.append(", context=").append(context);
        sb.append(", image=").append(image);
        sb.append(", area=").append(area);
        sb.append(", updateTime=").append(updateTime);
        sb.append("]");
        return sb.toString();
    }
}
