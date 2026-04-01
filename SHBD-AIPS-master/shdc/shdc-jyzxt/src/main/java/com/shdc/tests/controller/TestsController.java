package com.shdc.tests.controller;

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
import com.shdc.tests.domain.Tests;
import com.shdc.tests.service.ITestsService;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.common.core.page.TableDataInfo;

/**
 * 测试信息Controller
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
@RestController
@RequestMapping("/tests/tests")
public class TestsController extends BaseController
{
    @Autowired
    private ITestsService testsService;

    /**
     * 查询测试信息列表
     */
    @PreAuthorize("@ss.hasPermi('tests:tests:list')")
    @GetMapping("/list")
    public TableDataInfo list(Tests tests)
    {
        startPage();
        List<Tests> list = testsService.selectTestsList(tests);
        return getDataTable(list);
    }

    /**
     * 导出测试信息列表
     */
    @PreAuthorize("@ss.hasPermi('tests:tests:export')")
    @Log(title = "测试信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Tests tests)
    {
        List<Tests> list = testsService.selectTestsList(tests);
        ExcelUtil<Tests> util = new ExcelUtil<Tests>(Tests.class);
        util.exportExcel(response, list, "测试信息数据");
    }

    /**
     * 获取测试信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('tests:tests:query')")
    @GetMapping(value = "/{testId}")
    public AjaxResult getInfo(@PathVariable("testId") Long testId)
    {
        return success(testsService.selectTestsByTestId(testId));
    }

    /**
     * 新增测试信息
     */
    @PreAuthorize("@ss.hasPermi('tests:tests:add')")
    @Log(title = "测试信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Tests tests)
    {
        return toAjax(testsService.insertTests(tests));
    }

    /**
     * 修改测试信息
     */
    @PreAuthorize("@ss.hasPermi('tests:tests:edit')")
    @Log(title = "测试信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Tests tests)
    {
        return toAjax(testsService.updateTests(tests));
    }

    /**
     * 删除测试信息
     */
    @PreAuthorize("@ss.hasPermi('tests:tests:remove')")
    @Log(title = "测试信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{testIds}")
    public AjaxResult remove(@PathVariable Long[] testIds)
    {
        return toAjax(testsService.deleteTestsByTestIds(testIds));
    }
}
