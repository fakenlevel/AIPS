package com.shdc.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 电子病历对象 medical_record
 * 
 * @author ruoyi
 * @date 2025-07-27
 */
public class MedicalRecord extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 病历ID */
    @Excel(name = "病历ID")
    private Long recordId;

    /** 患者姓名 */
    @Excel(name = "患者姓名")
    private String patientName;

    /** 医生姓名 */
    @Excel(name = "医生姓名")
    private String doctorName;

    /** 科室名称 */
    @Excel(name = "科室名称")
    private String deptName;

    @Excel(name = "病历标题")
    private String recordTitle;

    @Excel(name = "病历详细内容")
    private String recordContent;

    @Excel(name = "病历类型")
    private String recordType;

    /** 就诊日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "就诊日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date visitDate;

    @Excel(name = "诊断结果")
    private String diagnosis;

    @Excel(name = "治疗方案")
    private String treatment;

    @Excel(name = "处方信息")
    private String prescription;

    /** 病历状态 */
    @Excel(name = "病历状态")
    private String status;

    @Excel(name = "是否加密")
    private Integer isEncrypted;

    /** 访问级别 */
    @Excel(name = "访问级别")
    private String accessLevel;

    @Excel(name = "创建时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date createdTime;

    /** 更新时间(自动更新) */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "更新时间(自动更新)", width = 30, dateFormat = "yyyy-MM-dd")
    private Date updatedTime;

    public void setRecordId(Long recordId) 
    {
        this.recordId = recordId;
    }

    public Long getRecordId() 
    {
        return recordId;
    }

    public void setPatientName(String patientName) 
    {
        this.patientName = patientName;
    }

    public String getPatientName() 
    {
        return patientName;
    }

    public void setDoctorName(String doctorName) 
    {
        this.doctorName = doctorName;
    }

    public String getDoctorName() 
    {
        return doctorName;
    }

    public void setDeptName(String deptName) 
    {
        this.deptName = deptName;
    }

    public String getDeptName() 
    {
        return deptName;
    }

    public void setRecordTitle(String recordTitle) 
    {
        this.recordTitle = recordTitle;
    }

    public String getRecordTitle() 
    {
        return recordTitle;
    }

    public void setRecordContent(String recordContent) 
    {
        this.recordContent = recordContent;
    }

    public String getRecordContent() 
    {
        return recordContent;
    }

    public void setRecordType(String recordType) 
    {
        this.recordType = recordType;
    }

    public String getRecordType() 
    {
        return recordType;
    }

    public void setVisitDate(Date visitDate) 
    {
        this.visitDate = visitDate;
    }

    public Date getVisitDate() 
    {
        return visitDate;
    }

    public void setDiagnosis(String diagnosis) 
    {
        this.diagnosis = diagnosis;
    }

    public String getDiagnosis() 
    {
        return diagnosis;
    }

    public void setTreatment(String treatment) 
    {
        this.treatment = treatment;
    }

    public String getTreatment() 
    {
        return treatment;
    }

    public void setPrescription(String prescription) 
    {
        this.prescription = prescription;
    }

    public String getPrescription() 
    {
        return prescription;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setIsEncrypted(Integer isEncrypted) 
    {
        this.isEncrypted = isEncrypted;
    }

    public Integer getIsEncrypted() 
    {
        return isEncrypted;
    }

    public void setAccessLevel(String accessLevel) 
    {
        this.accessLevel = accessLevel;
    }

    public String getAccessLevel() 
    {
        return accessLevel;
    }

    public void setCreatedTime(Date createdTime) 
    {
        this.createdTime = createdTime;
    }

    public Date getCreatedTime() 
    {
        return createdTime;
    }

    public void setUpdatedTime(Date updatedTime) 
    {
        this.updatedTime = updatedTime;
    }

    public Date getUpdatedTime() 
    {
        return updatedTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("recordId", getRecordId())
            .append("patientName", getPatientName())
            .append("doctorName", getDoctorName())
            .append("deptName", getDeptName())
            .append("recordTitle", getRecordTitle())
            .append("recordContent", getRecordContent())
            .append("recordType", getRecordType())
            .append("visitDate", getVisitDate())
            .append("diagnosis", getDiagnosis())
            .append("treatment", getTreatment())
            .append("prescription", getPrescription())
            .append("status", getStatus())
            .append("isEncrypted", getIsEncrypted())
            .append("accessLevel", getAccessLevel())
            .append("createdTime", getCreatedTime())
            .append("updatedTime", getUpdatedTime())
            .toString();
    }
}
