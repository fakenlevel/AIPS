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
import com.shdc.UserService.domain.Resolve;
import com.shdc.UserService.service.IResolveService;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.common.core.page.TableDataInfo;

/**
 * 反馈处理Controller
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
@RestController
@RequestMapping("/UserService/reslove")
public class ResolveController extends BaseController
{
    @Autowired
    private IResolveService resolveService;

    /**
     * 查询反馈处理列表
     */
    @PreAuthorize("@ss.hasPermi('UserService:reslove:list')")
    @GetMapping("/list")
    public TableDataInfo list(Resolve resolve)
    {
        startPage();
        List<Resolve> list = resolveService.selectResolveList(resolve);
        return getDataTable(list);
    }

    /**
     * 导出反馈处理列表
     */
    @PreAuthorize("@ss.hasPermi('UserService:reslove:export')")
    @Log(title = "反馈处理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Resolve resolve)
    {
        List<Resolve> list = resolveService.selectResolveList(resolve);
        ExcelUtil<Resolve> util = new ExcelUtil<Resolve>(Resolve.class);
        util.exportExcel(response, list, "反馈处理数据");
    }

    /**
     * 获取反馈处理详细信息
     */
    @PreAuthorize("@ss.hasPermi('UserService:reslove:query')")
    @GetMapping(value = "/{fdId}")
    public AjaxResult getInfo(@PathVariable("fdId") Long fdId)
    {
        return success(resolveService.selectResolveByFdId(fdId));
    }

    /**
     * 新增反馈处理
     */
    @PreAuthorize("@ss.hasPermi('UserService:reslove:add')")
    @Log(title = "反馈处理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Resolve resolve)
    {
        return toAjax(resolveService.insertResolve(resolve));
    }

    /**
     * 修改反馈处理
     */
    @PreAuthorize("@ss.hasPermi('UserService:reslove:edit')")
    @Log(title = "反馈处理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Resolve resolve)
    {
        return toAjax(resolveService.updateResolve(resolve));
    }

    /**
     * 删除反馈处理
     */
    @PreAuthorize("@ss.hasPermi('UserService:reslove:remove')")
    @Log(title = "反馈处理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{fdIds}")
    public AjaxResult remove(@PathVariable Long[] fdIds)
    {
        return toAjax(resolveService.deleteResolveByFdIds(fdIds));
    }
}
