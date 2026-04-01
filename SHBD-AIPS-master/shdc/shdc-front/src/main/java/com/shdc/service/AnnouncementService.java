package com.shdc.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.shdc.domain.Announcement;
import com.shdc.utils.Result;
import org.springframework.stereotype.Service;

/**
* @author 26349
* @description 针对表【announcement(公告信息表)】的数据库操作Service
* @createDate 2025-05-24 18:00:34
*/
@Service
public interface AnnouncementService extends IService<Announcement> {

    Result getActitle();

    Result getAcDetail(Long id);
}
