package com.shdc.ac.mapper;

import com.shdc.ac.domain.Announcement1;

import java.util.List;

/**
 * 公告信息Mapper接口
 * 
 * @author kehan
 * @date 2025-05-24
 */
public interface Announcement1Mapper 
{
    /**
     * 查询公告信息
     * 
     * @param acId 公告信息主键
     * @return 公告信息
     */
    public Announcement1 selectAnnouncement1ByAcId(Long acId);

    /**
     * 查询公告信息列表
     * 
     * @param announcement1 公告信息
     * @return 公告信息集合
     */
    public List<Announcement1> selectAnnouncement1List(Announcement1 announcement1);

    /**
     * 新增公告信息
     * 
     * @param announcement1 公告信息
     * @return 结果
     */
    public int insertAnnouncement1(Announcement1 announcement1);

    /**
     * 修改公告信息
     * 
     * @param announcement1 公告信息
     * @return 结果
     */
    public int updateAnnouncement1(Announcement1 announcement1);

    /**
     * 删除公告信息
     * 
     * @param acId 公告信息主键
     * @return 结果
     */
    public int deleteAnnouncement1ByAcId(Long acId);

    /**
     * 批量删除公告信息
     * 
     * @param acIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteAnnouncement1ByAcIds(Long[] acIds);
}
