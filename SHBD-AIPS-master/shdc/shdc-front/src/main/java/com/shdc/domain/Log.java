package com.shdc.domain;

import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
public class Log {
    @TableField(value = "user_id")
    private Long userId;
    @TableField(value = "username")
    private String username;
    @TableField(value = "news_id")
    private Long newsId;
    @TableField(value = "news_title")
    private String newsTitle;
}
