package com.shdc.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.shdc.domain.AcTitleDTO;
import com.shdc.domain.Announcement;
import com.shdc.mapper.AnnouncementMapper;
import com.shdc.service.AnnouncementService;
import com.shdc.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author 26349
* @description 针对表【announcement(公告信息表)】的数据库操作Service实现
* @createDate 2025-05-24 18:00:34
*/
@Service
public class AnnouncementServiceImpl extends ServiceImpl<AnnouncementMapper, Announcement>
    implements AnnouncementService{

    @Autowired
    private AnnouncementMapper  announcementMapper;
    @Override
    public Result getActitle() {
        List<AcTitleDTO> actitle = announcementMapper.getActitle();

        return Result.ok(actitle);
    }

    @Override
    public Result getAcDetail(Long id) {
        Announcement  acDetail = announcementMapper.getAcDetail(id);
        return Result.ok(acDetail);
    }
}




