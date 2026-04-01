package com.shdc.consult.service.impl;

import com.shdc.consult.domain.ConsultationTable;
import com.shdc.consult.mapper.ConsultationTableMapper;
import com.shdc.consult.service.ConsultationTableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 咨询表Service实现类
 */
@Service
public class ConsultationTableServiceImpl implements ConsultationTableService {

    @Autowired
    private ConsultationTableMapper consultationTableMapper;

    @Override
    public List<ConsultationTable> selectConsultationTableList(ConsultationTable consultationTable) {
        return consultationTableMapper.selectConsultationTableList(consultationTable);
    }

    @Override
    public ConsultationTable selectConsultationTableById(Long consultId) {
        return consultationTableMapper.selectConsultationTableById(consultId);
    }

    @Override
    public int insertConsultationTable(ConsultationTable consultationTable) {
        return consultationTableMapper.insertConsultationTable(consultationTable);
    }

    @Override
    public int updateConsultationTable(ConsultationTable consultationTable) {
        return consultationTableMapper.updateConsultationTable(consultationTable);
    }

    @Override
    public int deleteConsultationTableById(Long consultId) {
        return consultationTableMapper.deleteConsultationTableById(consultId);
    }
}
