package com.shdc.system.controller;

import java.util.Collections;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.shdc.common.utils.poi.ExcelUtil;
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
import com.shdc.system.domain.MedicalRecord;
import com.shdc.system.service.IMedicalRecordService;

import com.shdc.common.core.page.TableDataInfo;

/**
 * 电子病历Controller
 * 
 * @author ruoyi
 * @date 2025-07-27
 */
@RestController
@RequestMapping("/system/record")
public class MedicalRecordController extends BaseController
{
    @Autowired
    private IMedicalRecordService medicalRecordService;

    /**
     * 查询电子病历列表
     */
    @PreAuthorize("@ss.hasPermi('system:record:list')")
    @GetMapping("/list")
    public TableDataInfo list(MedicalRecord medicalRecord)
    {
        startPage();
        List<MedicalRecord> list = medicalRecordService.selectMedicalRecordList(medicalRecord);
        return getDataTable(list);
    }

    /**
     * 导出电子病历列表
     */
    @PreAuthorize("@ss.hasPermi('system:record:export')")
    @Log(title = "电子病历", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, MedicalRecord medicalRecord)
    {
        if (medicalRecord.getRecordId() != null) {
            MedicalRecord singleRecord = medicalRecordService.selectMedicalRecordByRecordId(medicalRecord.getRecordId());
            if (singleRecord != null) {
                List<MedicalRecord> list = Collections.singletonList(singleRecord);
                ExcelUtil<MedicalRecord> util = new ExcelUtil<>(MedicalRecord.class);
                util.exportExcel(response, list, "电子病历数据");
            }
        }
    }

    /**
     * 获取电子病历详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:record:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        return success(medicalRecordService.selectMedicalRecordByRecordId(recordId));
    }

    /**
     * 新增电子病历
     */
    @PreAuthorize("@ss.hasPermi('system:record:add')")
    @Log(title = "电子病历", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody MedicalRecord medicalRecord)
    {
        return toAjax(medicalRecordService.insertMedicalRecord(medicalRecord));
    }

    /**
     * 修改电子病历
     */
    @PreAuthorize("@ss.hasPermi('system:record:edit')")
    @Log(title = "电子病历", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody MedicalRecord medicalRecord)
    {
        return toAjax(medicalRecordService.updateMedicalRecord(medicalRecord));
    }

    /**
     * 删除电子病历
     */
    @PreAuthorize("@ss.hasPermi('system:record:remove')")
    @Log(title = "电子病历", businessType = BusinessType.DELETE)
	@DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(medicalRecordService.deleteMedicalRecordByRecordIds(recordIds));
    }
}
