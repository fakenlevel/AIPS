package com.shdc.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.system.mapper.MedicalRecordMapper;
import com.shdc.system.domain.MedicalRecord;
import com.shdc.system.service.IMedicalRecordService;

/**
 * 电子病历Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-07-27
 */
@Service
public class MedicalRecordServiceImpl implements IMedicalRecordService 
{
    @Autowired
    private MedicalRecordMapper medicalRecordMapper;

    /**
     * 查询电子病历
     * 
     * @param recordId 电子病历主键
     * @return 电子病历
     */
    @Override
    public MedicalRecord selectMedicalRecordByRecordId(Long recordId)
    {
        return medicalRecordMapper.selectMedicalRecordByRecordId(recordId);
    }

    /**
     * 查询电子病历列表
     * 
     * @param medicalRecord 电子病历
     * @return 电子病历
     */
    @Override
    public List<MedicalRecord> selectMedicalRecordList(MedicalRecord medicalRecord)
    {
        return medicalRecordMapper.selectMedicalRecordList(medicalRecord);
    }

    /**
     * 新增电子病历
     * 
     * @param medicalRecord 电子病历
     * @return 结果
     */
    @Override
    public int insertMedicalRecord(MedicalRecord medicalRecord)
    {
        return medicalRecordMapper.insertMedicalRecord(medicalRecord);
    }

    /**
     * 修改电子病历
     * 
     * @param medicalRecord 电子病历
     * @return 结果
     */
    @Override
    public int updateMedicalRecord(MedicalRecord medicalRecord)
    {
        return medicalRecordMapper.updateMedicalRecord(medicalRecord);
    }

    /**
     * 批量删除电子病历
     * 
     * @param recordIds 需要删除的电子病历主键
     * @return 结果
     */
    @Override
    public int deleteMedicalRecordByRecordIds(Long[] recordIds)
    {
        return medicalRecordMapper.deleteMedicalRecordByRecordIds(recordIds);
    }

    /**
     * 删除电子病历信息
     * 
     * @param recordId 电子病历主键
     * @return 结果
     */
    @Override
    public int deleteMedicalRecordByRecordId(Long recordId)
    {
        return medicalRecordMapper.deleteMedicalRecordByRecordId(recordId);
    }


}
