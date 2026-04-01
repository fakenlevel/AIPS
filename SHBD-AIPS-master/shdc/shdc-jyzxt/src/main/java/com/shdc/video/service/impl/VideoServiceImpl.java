package com.shdc.video.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.video.mapper.VideoMapper;
import com.shdc.video.domain.Video;
import com.shdc.video.service.IVideoService;

/**
 * 视频发布Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
@Service
public class VideoServiceImpl implements IVideoService 
{
    @Autowired
    private VideoMapper videoMapper;

    /**
     * 查询视频发布
     * 
     * @param videoId 视频发布主键
     * @return 视频发布
     */
    @Override
    public Video selectVideoByVideoId(Long videoId)
    {
        return videoMapper.selectVideoByVideoId(videoId);
    }

    /**
     * 查询视频发布列表
     * 
     * @param video 视频发布
     * @return 视频发布
     */
    @Override
    public List<Video> selectVideoList(Video video)
    {
        return videoMapper.selectVideoList(video);
    }

    /**
     * 新增视频发布
     * 
     * @param video 视频发布
     * @return 结果
     */
    @Override
    public int insertVideo(Video video)
    {
        return videoMapper.insertVideo(video);
    }

    /**
     * 修改视频发布
     * 
     * @param video 视频发布
     * @return 结果
     */
    @Override
    public int updateVideo(Video video)
    {
        return videoMapper.updateVideo(video);
    }

    /**
     * 批量删除视频发布
     * 
     * @param videoIds 需要删除的视频发布主键
     * @return 结果
     */
    @Override
    public int deleteVideoByVideoIds(Long[] videoIds)
    {
        return videoMapper.deleteVideoByVideoIds(videoIds);
    }

    /**
     * 删除视频发布信息
     * 
     * @param videoId 视频发布主键
     * @return 结果
     */
    @Override
    public int deleteVideoByVideoId(Long videoId)
    {
        return videoMapper.deleteVideoByVideoId(videoId);
    }
}
