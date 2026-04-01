package com.shdc.video.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.shdc.common.annotation.Log;
import com.shdc.common.core.controller.BaseController;
import com.shdc.common.core.domain.AjaxResult;
import com.shdc.common.enums.BusinessType;
import com.shdc.video.domain.Video;
import com.shdc.video.service.IVideoService;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.common.core.page.TableDataInfo;

/**
 * 视频发布Controller
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
@RestController
@RequestMapping("/video/video")
public class VideoController extends BaseController
{
    @Autowired
    private IVideoService videoService;

    /**
     * 查询视频发布列表
     */
    @PreAuthorize("@ss.hasPermi('video:video:list')")
    @GetMapping("/list")
    public TableDataInfo list(Video video)
    {
        startPage();
        List<Video> list = videoService.selectVideoList(video);
        return getDataTable(list);
    }

    /**
     * 导出视频发布列表
     */
    @PreAuthorize("@ss.hasPermi('video:video:export')")
    @Log(title = "视频发布", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Video video)
    {
        List<Video> list = videoService.selectVideoList(video);
        ExcelUtil<Video> util = new ExcelUtil<Video>(Video.class);
        util.exportExcel(response, list, "视频发布数据");
    }

    /**
     * 获取视频发布详细信息
     */
    @PreAuthorize("@ss.hasPermi('video:video:query')")
    @GetMapping(value = "/{videoId}")
    public AjaxResult getInfo(@PathVariable("videoId") Long videoId)
    {
        return success(videoService.selectVideoByVideoId(videoId));
    }

    /**
     * 新增视频发布
     */
    @PreAuthorize("@ss.hasPermi('video:video:add')")
    @Log(title = "视频发布", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Video video)
    {
        return toAjax(videoService.insertVideo(video));
    }

    /**
     * 修改视频发布
     */
    @PreAuthorize("@ss.hasPermi('video:video:edit')")
    @Log(title = "视频发布", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Video video)
    {
        return toAjax(videoService.updateVideo(video));
    }

    /**
     * 删除视频发布
     */
    @PreAuthorize("@ss.hasPermi('video:video:remove')")
    @Log(title = "视频发布", businessType = BusinessType.DELETE)
	@DeleteMapping("/{videoIds}")
    public AjaxResult remove(@PathVariable Long[] videoIds)
    {
        return toAjax(videoService.deleteVideoByVideoIds(videoIds));
    }
}
