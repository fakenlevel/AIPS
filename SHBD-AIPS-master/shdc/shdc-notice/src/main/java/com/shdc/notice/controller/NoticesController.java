package com.shdc.notice.controller;

import com.shdc.common.annotation.Log;
import com.shdc.common.core.controller.BaseController;
import com.shdc.common.core.domain.AjaxResult;
import com.shdc.common.core.page.TableDataInfo;
import com.shdc.common.enums.BusinessType;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.notice.domain.Notices;
import com.shdc.notice.service.INoticesService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 通知编辑与管理Controller
 * 
 * @author kehan
 * @date 2025-05-21
 */
@RestController
@RequestMapping("/notice/notices")
public class NoticesController extends BaseController
{
    @Autowired
    private INoticesService noticesService;

    /**
     * 查询通知编辑与管理列表
     */
    @PreAuthorize("@ss.hasPermi('notice:notices:list')")
    @GetMapping("/list")
    public TableDataInfo list(Notices notices)
    {
        startPage();
        List<Notices> list = noticesService.selectNoticesList(notices);
        return getDataTable(list);
    }

    /**
     * 导出通知编辑与管理列表
     */
    @PreAuthorize("@ss.hasPermi('notice:notices:export')")
    @Log(title = "通知编辑与管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Notices notices)
    {
        List<Notices> list = noticesService.selectNoticesList(notices);
        ExcelUtil<Notices> util = new ExcelUtil<Notices>(Notices.class);
        util.exportExcel(response, list, "通知编辑与管理数据");
    }

    /**
     * 获取通知编辑与管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('notice:notices:query')")
    @GetMapping(value = "/{noticeId}")
    public AjaxResult getInfo(@PathVariable("noticeId") Long noticeId)
    {
        return success(noticesService.selectNoticesByNoticeId(noticeId));
    }

    /**
     * 新增通知编辑与管理
     */
    @PreAuthorize("@ss.hasPermi('notice:notices:add')")
    @Log(title = "通知编辑与管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Notices notices)
    {
        return toAjax(noticesService.insertNotices(notices));
    }

    /**
     * 修改通知编辑与管理
     */
    @PreAuthorize("@ss.hasPermi('notice:notices:edit')")
    @Log(title = "通知编辑与管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Notices notices)
    {
        return toAjax(noticesService.updateNotices(notices));
    }

    /**
     * 删除通知编辑与管理
     */
    @PreAuthorize("@ss.hasPermi('notice:notices:remove')")
    @Log(title = "通知编辑与管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{noticeIds}")
    public AjaxResult remove(@PathVariable Long[] noticeIds)
    {
        return toAjax(noticesService.deleteNoticesByNoticeIds(noticeIds));
    }
}
