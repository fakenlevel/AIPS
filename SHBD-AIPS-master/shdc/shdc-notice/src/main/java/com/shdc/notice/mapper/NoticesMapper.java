package com.shdc.notice.mapper;

import com.shdc.notice.domain.Notices;

import java.util.List;

/**
 * 通知编辑与管理Mapper接口
 * 
 * @author kehan
 * @date 2025-05-21
 */
public interface NoticesMapper 
{
    /**
     * 查询通知编辑与管理
     * 
     * @param noticeId 通知编辑与管理主键
     * @return 通知编辑与管理
     */
    public Notices selectNoticesByNoticeId(Long noticeId);

    /**
     * 查询通知编辑与管理列表
     * 
     * @param notices 通知编辑与管理
     * @return 通知编辑与管理集合
     */
    public List<Notices> selectNoticesList(Notices notices);

    /**
     * 新增通知编辑与管理
     * 
     * @param notices 通知编辑与管理
     * @return 结果
     */
    public int insertNotices(Notices notices);

    /**
     * 修改通知编辑与管理
     * 
     * @param notices 通知编辑与管理
     * @return 结果
     */
    public int updateNotices(Notices notices);

    /**
     * 删除通知编辑与管理
     * 
     * @param noticeId 通知编辑与管理主键
     * @return 结果
     */
    public int deleteNoticesByNoticeId(Long noticeId);

    /**
     * 批量删除通知编辑与管理
     * 
     * @param noticeIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteNoticesByNoticeIds(Long[] noticeIds);
}
