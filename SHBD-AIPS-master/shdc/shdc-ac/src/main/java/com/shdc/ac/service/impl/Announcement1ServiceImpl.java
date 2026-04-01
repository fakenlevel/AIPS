package com.shdc.ac.service.impl;

import com.shdc.ac.domain.Announcement1;
import com.shdc.ac.mapper.Announcement1Mapper;
import com.shdc.ac.service.IAnnouncement1Service;
import com.shdc.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 公告信息Service业务层处理
 * 
 * @author kehan
 * @date 2025-05-24
 */
@Service
public class Announcement1ServiceImpl implements IAnnouncement1Service 
{
    @Autowired
    private Announcement1Mapper announcement1Mapper;

    /**
     * 查询公告信息
     * 
     * @param acId 公告信息主键
     * @return 公告信息
     */
    @Override
    public Announcement1 selectAnnouncement1ByAcId(Long acId)
    {
        return announcement1Mapper.selectAnnouncement1ByAcId(acId);
    }

    /**
     * 查询公告信息列表
     * 
     * @param announcement1 公告信息
     * @return 公告信息
     */
    @Override
    public List<Announcement1> selectAnnouncement1List(Announcement1 announcement1)
    {
        return announcement1Mapper.selectAnnouncement1List(announcement1);
    }

    /**
     * 新增公告信息
     * 
     * @param announcement1 公告信息
     * @return 结果
     */
    @Override
    public int insertAnnouncement1(Announcement1 announcement1)
    {
        return announcement1Mapper.insertAnnouncement1(announcement1);
    }

    /**
     * 修改公告信息
     * 
     * @param announcement1 公告信息
     * @return 结果
     */
    @Override
    public int updateAnnouncement1(Announcement1 announcement1)
    {
        announcement1.setUpdateTime(DateUtils.getNowDate());
        return announcement1Mapper.updateAnnouncement1(announcement1);
    }

    /**
     * 批量删除公告信息
     * 
     * @param acIds 需要删除的公告信息主键
     * @return 结果
     */
    @Override
    public int deleteAnnouncement1ByAcIds(Long[] acIds)
    {
        return announcement1Mapper.deleteAnnouncement1ByAcIds(acIds);
    }

    /**
     * 删除公告信息信息
     * 
     * @param acId 公告信息主键
     * @return 结果
     */
    @Override
    public int deleteAnnouncement1ByAcId(Long acId)
    {
        return announcement1Mapper.deleteAnnouncement1ByAcId(acId);
    }
}
