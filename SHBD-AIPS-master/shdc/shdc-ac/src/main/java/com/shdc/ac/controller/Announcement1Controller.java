package com.shdc.ac.controller;

import com.shdc.ac.domain.Announcement1;
import com.shdc.ac.service.IAnnouncement1Service;
import com.shdc.common.annotation.Log;
import com.shdc.common.core.controller.BaseController;
import com.shdc.common.core.domain.AjaxResult;
import com.shdc.common.core.page.TableDataInfo;
import com.shdc.common.enums.BusinessType;
import com.shdc.common.utils.poi.ExcelUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 公告信息Controller
 * 
 * @author kehan
 * @date 2025-05-24
 */
@RestController
@RequestMapping("/ry-ac/ac")
public class Announcement1Controller extends BaseController
{
    @Autowired
    private IAnnouncement1Service announcement1Service;

    /**
     * 查询公告信息列表
     */
    @PreAuthorize("@ss.hasPermi('ry-ac:ac:list')")
    @GetMapping("/list")
    public TableDataInfo list(Announcement1 announcement1)
    {
        startPage();
        List<Announcement1> list = announcement1Service.selectAnnouncement1List(announcement1);
        return getDataTable(list);
    }

    /**
     * 导出公告信息列表
     */
    @PreAuthorize("@ss.hasPermi('ry-ac:ac:export')")
    @Log(title = "公告信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Announcement1 announcement1)
    {
        List<Announcement1> list = announcement1Service.selectAnnouncement1List(announcement1);
        ExcelUtil<Announcement1> util = new ExcelUtil<Announcement1>(Announcement1.class);
        util.exportExcel(response, list, "公告信息数据");
    }

    /**
     * 获取公告信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('ry-ac:ac:query')")
    @GetMapping(value = "/{acId}")
    public AjaxResult getInfo(@PathVariable("acId") Long acId)
    {
        return success(announcement1Service.selectAnnouncement1ByAcId(acId));
    }

    /**
     * 新增公告信息
     */
    @PreAuthorize("@ss.hasPermi('ry-ac:ac:add')")
    @Log(title = "公告信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Announcement1 announcement1)
    {
        return toAjax(announcement1Service.insertAnnouncement1(announcement1));
    }

    /**
     * 修改公告信息
     */
    @PreAuthorize("@ss.hasPermi('ry-ac:ac:edit')")
    @Log(title = "公告信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Announcement1 announcement1)
    {
        return toAjax(announcement1Service.updateAnnouncement1(announcement1));
    }

    /**
     * 删除公告信息
     */
    @PreAuthorize("@ss.hasPermi('ry-ac:ac:remove')")
    @Log(title = "公告信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{acIds}")
    public AjaxResult remove(@PathVariable Long[] acIds)
    {
        return toAjax(announcement1Service.deleteAnnouncement1ByAcIds(acIds));
    }
}
