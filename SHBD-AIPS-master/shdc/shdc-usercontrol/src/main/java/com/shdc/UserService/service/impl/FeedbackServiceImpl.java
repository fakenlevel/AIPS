package com.shdc.UserService.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.UserService.mapper.FeedbackMapper;
import com.shdc.UserService.domain.Feedback;
import com.shdc.UserService.service.IFeedbackService;

/**
 * 反馈中心Service业务层处理
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
@Service
public class FeedbackServiceImpl implements IFeedbackService 
{
    @Autowired
    private FeedbackMapper feedbackMapper;

    /**
     * 查询反馈中心
     * 
     * @param fdId 反馈中心主键
     * @return 反馈中心
     */
    @Override
    public Feedback selectFeedbackByFdId(Long fdId)
    {
        return feedbackMapper.selectFeedbackByFdId(fdId);
    }

    /**
     * 查询反馈中心列表
     * 
     * @param feedback 反馈中心
     * @return 反馈中心
     */
    @Override
    public List<Feedback> selectFeedbackList(Feedback feedback)
    {
        return feedbackMapper.selectFeedbackList(feedback);
    }

    /**
     * 新增反馈中心
     * 
     * @param feedback 反馈中心
     * @return 结果
     */
    @Override
    public int insertFeedback(Feedback feedback)
    {
        return feedbackMapper.insertFeedback(feedback);
    }

    /**
     * 修改反馈中心
     * 
     * @param feedback 反馈中心
     * @return 结果
     */
    @Override
    public int updateFeedback(Feedback feedback)
    {
        return feedbackMapper.updateFeedback(feedback);
    }

    /**
     * 批量删除反馈中心
     * 
     * @param fdIds 需要删除的反馈中心主键
     * @return 结果
     */
    @Override
    public int deleteFeedbackByFdIds(Long[] fdIds)
    {
        return feedbackMapper.deleteFeedbackByFdIds(fdIds);
    }

    /**
     * 删除反馈中心信息
     * 
     * @param fdId 反馈中心主键
     * @return 结果
     */
    @Override
    public int deleteFeedbackByFdId(Long fdId)
    {
        return feedbackMapper.deleteFeedbackByFdId(fdId);
    }
}
