package com.shdc.qa.controller;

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
import com.shdc.qa.domain.Qa;
import com.shdc.qa.service.IQaService;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.common.core.page.TableDataInfo;

/**
 * 问答Controller
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
@RestController
@RequestMapping("/qa/qa")
public class QaController extends BaseController
{
    @Autowired
    private IQaService qaService;

    /**
     * 查询问答列表
     */
    @PreAuthorize("@ss.hasPermi('qa:qa:list')")
    @GetMapping("/list")
    public TableDataInfo list(Qa qa)
    {
        startPage();
        List<Qa> list = qaService.selectQaList(qa);
        return getDataTable(list);
    }

    /**
     * 导出问答列表
     */
    @PreAuthorize("@ss.hasPermi('qa:qa:export')")
    @Log(title = "问答", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Qa qa)
    {
        List<Qa> list = qaService.selectQaList(qa);
        ExcelUtil<Qa> util = new ExcelUtil<Qa>(Qa.class);
        util.exportExcel(response, list, "问答数据");
    }

    /**
     * 获取问答详细信息
     */
    @PreAuthorize("@ss.hasPermi('qa:qa:query')")
    @GetMapping(value = "/{qaId}")
    public AjaxResult getInfo(@PathVariable("qaId") Long qaId)
    {
        return success(qaService.selectQaByQaId(qaId));
    }

    /**
     * 新增问答
     */
    @PreAuthorize("@ss.hasPermi('qa:qa:add')")
    @Log(title = "问答", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Qa qa)
    {
        return toAjax(qaService.insertQa(qa));
    }

    /**
     * 修改问答
     */
    @PreAuthorize("@ss.hasPermi('qa:qa:edit')")
    @Log(title = "问答", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Qa qa)
    {
        return toAjax(qaService.updateQa(qa));
    }

    /**
     * 删除问答
     */
    @PreAuthorize("@ss.hasPermi('qa:qa:remove')")
    @Log(title = "问答", businessType = BusinessType.DELETE)
	@DeleteMapping("/{qaIds}")
    public AjaxResult remove(@PathVariable Long[] qaIds)
    {
        return toAjax(qaService.deleteQaByQaIds(qaIds));
    }
}
