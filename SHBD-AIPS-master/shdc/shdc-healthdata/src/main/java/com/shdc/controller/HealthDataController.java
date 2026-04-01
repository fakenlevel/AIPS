package com.shdc.controller;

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
import com.shdc.domain.HealthData;
import com.shdc.service.IHealthDataService;
import com.shdc.common.utils.poi.ExcelUtil;
import com.shdc.common.core.page.TableDataInfo;

/**
 * 健康数据Controller
 * 
 * @author ruoyi
 * @date 2025-05-24
 */
@RestController
@RequestMapping("/system/healthData")
public class HealthDataController extends BaseController
{
    @Autowired
    private IHealthDataService healthDataService;

    /**
     * 查询健康数据列表
     */
    @PreAuthorize("@ss.hasPermi('system:healthData:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthData healthData)
    {
        startPage();
        List<HealthData> list = healthDataService.selectHealthDataList(healthData);
        return getDataTable(list);
    }

    /**
     * 导出健康数据列表
     */
    @PreAuthorize("@ss.hasPermi('system:healthData:export')")
    @Log(title = "健康数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, HealthData healthData)
    {
        List<HealthData> list = healthDataService.selectHealthDataList(healthData);
        ExcelUtil<HealthData> util = new ExcelUtil<HealthData>(HealthData.class);
        util.exportExcel(response, list, "健康数据数据");
    }

    /**
     * 获取健康数据详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:healthData:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(healthDataService.selectHealthDataById(id));
    }

    /**
     * 新增健康数据
     */
    @PreAuthorize("@ss.hasPermi('system:healthData:add')")
    @Log(title = "健康数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthData healthData)
    {
        return toAjax(healthDataService.insertHealthData(healthData));
    }

    /**
     * 修改健康数据
     */
    @PreAuthorize("@ss.hasPermi('system:healthData:edit')")
    @Log(title = "健康数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthData healthData)
    {
        return toAjax(healthDataService.updateHealthData(healthData));
    }

    /**
     * 删除健康数据
     */
    @PreAuthorize("@ss.hasPermi('system:healthData:remove')")
    @Log(title = "健康数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(healthDataService.deleteHealthDataByIds(ids));
    }
}
