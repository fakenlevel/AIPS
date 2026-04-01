package com.shdc.domain;

import lombok.Data;

import java.util.Date;

@Data
public class NoticeTitleDTO {
    private int id;
    private String title;
    private Date updateTime;
    private Integer urgent;
}