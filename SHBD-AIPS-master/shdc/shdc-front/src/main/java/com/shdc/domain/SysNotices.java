package com.shdc.domain;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * @TableName sys_notices
 */
@TableName(value ="sys_notices")
@Data
public class SysNotices {
    private Long noticeId;

    private String noticeTitle;

    private String author;

    private Long userId;

    private String username;

    private Date time;

    private String context;

    private Date updateTime;

    private Integer urgent;
}