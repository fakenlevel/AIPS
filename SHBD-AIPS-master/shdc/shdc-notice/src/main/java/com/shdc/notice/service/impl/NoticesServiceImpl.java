package com.shdc.notice.service.impl;

import com.shdc.common.utils.DateUtils;
import com.shdc.notice.domain.Notices;
import com.shdc.notice.mapper.NoticesMapper;
import com.shdc.notice.service.INoticesService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 通知编辑与管理Service业务层处理
 * 
 * @author kehan
 * @date 2025-05-21
 */
@Service
public class NoticesServiceImpl implements INoticesService 
{
    @Autowired
    private NoticesMapper noticesMapper;

    /**
     * 查询通知编辑与管理
     * 
     * @param noticeId 通知编辑与管理主键
     * @return 通知编辑与管理
     */
    @Override
    public Notices selectNoticesByNoticeId(Long noticeId)
    {
        return noticesMapper.selectNoticesByNoticeId(noticeId);
    }

    /**
     * 查询通知编辑与管理列表
     * 
     * @param notices 通知编辑与管理
     * @return 通知编辑与管理
     */
    @Override
    public List<Notices> selectNoticesList(Notices notices)
    {
        return noticesMapper.selectNoticesList(notices);
    }

    /**
     * 新增通知编辑与管理
     * 
     * @param notices 通知编辑与管理
     * @return 结果
     */
    @Override
    public int insertNotices(Notices notices)
    {
        return noticesMapper.insertNotices(notices);
    }

    /**
     * 修改通知编辑与管理
     * 
     * @param notices 通知编辑与管理
     * @return 结果
     */
    @Override
    public int updateNotices(Notices notices)
    {
        notices.setUpdateTime(DateUtils.getNowDate());
        return noticesMapper.updateNotices(notices);
    }

    /**
     * 批量删除通知编辑与管理
     * 
     * @param noticeIds 需要删除的通知编辑与管理主键
     * @return 结果
     */
    @Override
    public int deleteNoticesByNoticeIds(Long[] noticeIds)
    {
        return noticesMapper.deleteNoticesByNoticeIds(noticeIds);
    }

    /**
     * 删除通知编辑与管理信息
     * 
     * @param noticeId 通知编辑与管理主键
     * @return 结果
     */
    @Override
    public int deleteNoticesByNoticeId(Long noticeId)
    {
        return noticesMapper.deleteNoticesByNoticeId(noticeId);
    }
}
