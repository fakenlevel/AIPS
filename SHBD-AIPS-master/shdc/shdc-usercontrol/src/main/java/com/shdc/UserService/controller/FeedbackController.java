package com.shdc.UserService.controller;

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
import com.shdc.UserService.domain.Feedback;
import com.shdc.UserService.service.IFeedbackService;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.common.core.page.TableDataInfo;

/**
 * 反馈中心Controller
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
@RestController
@RequestMapping("/UserService/feedback")
public class FeedbackController extends BaseController
{
    @Autowired
    private IFeedbackService feedbackService;

    /**
     * 查询反馈中心列表
     */
    @PreAuthorize("@ss.hasPermi('UserService:feedback:list')")
    @GetMapping("/list")
    public TableDataInfo list(Feedback feedback)
    {
        startPage();
        List<Feedback> list = feedbackService.selectFeedbackList(feedback);
        return getDataTable(list);
    }

    /**
     * 导出反馈中心列表
     */
    @PreAuthorize("@ss.hasPermi('UserService:feedback:export')")
    @Log(title = "反馈中心", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Feedback feedback)
    {
        List<Feedback> list = feedbackService.selectFeedbackList(feedback);
        ExcelUtil<Feedback> util = new ExcelUtil<Feedback>(Feedback.class);
        util.exportExcel(response, list, "反馈中心数据");
    }

    /**
     * 获取反馈中心详细信息
     */
    @PreAuthorize("@ss.hasPermi('UserService:feedback:query')")
    @GetMapping(value = "/{fdId}")
    public AjaxResult getInfo(@PathVariable("fdId") Long fdId)
    {
        return success(feedbackService.selectFeedbackByFdId(fdId));
    }

    /**
     * 新增反馈中心
     */
    @PreAuthorize("@ss.hasPermi('UserService:feedback:add')")
    @Log(title = "反馈中心", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Feedback feedback)
    {
        return toAjax(feedbackService.insertFeedback(feedback));
    }

    /**
     * 修改反馈中心
     */
    @PreAuthorize("@ss.hasPermi('UserService:feedback:edit')")
    @Log(title = "反馈中心", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Feedback feedback)
    {
        return toAjax(feedbackService.updateFeedback(feedback));
    }

    /**
     * 删除反馈中心
     */
    @PreAuthorize("@ss.hasPermi('UserService:feedback:remove')")
    @Log(title = "反馈中心", businessType = BusinessType.DELETE)
	@DeleteMapping("/{fdIds}")
    public AjaxResult remove(@PathVariable Long[] fdIds)
    {
        return toAjax(feedbackService.deleteFeedbackByFdIds(fdIds));
    }
}
