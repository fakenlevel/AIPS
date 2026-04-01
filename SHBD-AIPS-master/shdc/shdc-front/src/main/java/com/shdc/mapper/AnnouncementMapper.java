package com.shdc.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.shdc.domain.AcTitleDTO;
import com.shdc.domain.Announcement;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
* @author 26349
* @description 针对表【announcement(公告信息表)】的数据库操作Mapper
* @createDate 2025-05-24 18:00:34
* @Entity com.ruoyi.domain.Announcement
*/
@Mapper
public interface AnnouncementMapper extends BaseMapper<Announcement> {

    List<AcTitleDTO> getActitle();

    Announcement getAcDetail(Long id);
}




