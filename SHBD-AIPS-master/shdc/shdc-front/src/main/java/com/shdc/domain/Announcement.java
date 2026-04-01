package com.shdc.domain;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * @TableName announcement
 */
@TableName(value ="announcement")
@Data
public class Announcement {
    private Long acId;

    private String acTitle;

    private String author;

    private Long userId;

    private String username;

    private Date time;

    private String context;

    private Date updateTime;
}