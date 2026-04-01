package com.shdc.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.shdc.common.annotation.Excel;
import com.shdc.common.core.domain.BaseEntity;

/**
 * 健康数据对象 health_data
 * 
 * @author ruoyi
 * @date 2025-05-24
 */
public class HealthData extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long id;

    /** 年龄段 */
    @Excel(name = "年龄段")
    private String ageGroup;

    /** 性别 */
    @Excel(name = "性别")
    private String gender;

    /** 病史摘要 */
    @Excel(name = "病史摘要")
    private String medicalHistory;

    /** 省份 */
    @Excel(name = "省份")
    private String province;

    /** 基本信息摘要 */
    @Excel(name = "基本信息摘要")
    private String basicInfo;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setAgeGroup(String ageGroup) 
    {
        this.ageGroup = ageGroup;
    }

    public String getAgeGroup() 
    {
        return ageGroup;
    }

    public void setGender(String gender) 
    {
        this.gender = gender;
    }

    public String getGender() 
    {
        return gender;
    }

    public void setMedicalHistory(String medicalHistory) 
    {
        this.medicalHistory = medicalHistory;
    }

    public String getMedicalHistory() 
    {
        return medicalHistory;
    }

    public void setProvince(String province) 
    {
        this.province = province;
    }

    public String getProvince() 
    {
        return province;
    }

    public void setBasicInfo(String basicInfo) 
    {
        this.basicInfo = basicInfo;
    }

    public String getBasicInfo() 
    {
        return basicInfo;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("ageGroup", getAgeGroup())
            .append("gender", getGender())
            .append("medicalHistory", getMedicalHistory())
            .append("province", getProvince())
            .append("basicInfo", getBasicInfo())
            .append("createTime", getCreateTime())
            .toString();
    }
}
