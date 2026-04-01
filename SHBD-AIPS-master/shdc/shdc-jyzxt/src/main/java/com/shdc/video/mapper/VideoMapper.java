package com.shdc.video.mapper;

import java.util.List;
import com.shdc.video.domain.Video;

/**
 * 视频发布Mapper接口
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
public interface VideoMapper 
{
    /**
     * 查询视频发布
     * 
     * @param videoId 视频发布主键
     * @return 视频发布
     */
    public Video selectVideoByVideoId(Long videoId);

    /**
     * 查询视频发布列表
     * 
     * @param video 视频发布
     * @return 视频发布集合
     */
    public List<Video> selectVideoList(Video video);

    /**
     * 新增视频发布
     * 
     * @param video 视频发布
     * @return 结果
     */
    public int insertVideo(Video video);

    /**
     * 修改视频发布
     * 
     * @param video 视频发布
     * @return 结果
     */
    public int updateVideo(Video video);

    /**
     * 删除视频发布
     * 
     * @param videoId 视频发布主键
     * @return 结果
     */
    public int deleteVideoByVideoId(Long videoId);

    /**
     * 批量删除视频发布
     * 
     * @param videoIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVideoByVideoIds(Long[] videoIds);
}
