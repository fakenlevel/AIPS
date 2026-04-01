package com.shdc.consult.service;

import com.shdc.consult.domain.ConsultationTable;
import java.util.List;

/**
 * 咨询表Service接口
 */
public interface ConsultationTableService {
    /**
     * 查询咨询列表
     */
    List<ConsultationTable> selectConsultationTableList(ConsultationTable consultationTable);

    /**
     * 根据ID查询咨询
     */
    ConsultationTable selectConsultationTableById(Long consultId);

    /**
     * 新增咨询
     */
    int insertConsultationTable(ConsultationTable consultationTable);

    /**
     * 更新咨询
     */
    int updateConsultationTable(ConsultationTable consultationTable);

    /**
     * 删除咨询
     */
    int deleteConsultationTableById(Long consultId);
}
