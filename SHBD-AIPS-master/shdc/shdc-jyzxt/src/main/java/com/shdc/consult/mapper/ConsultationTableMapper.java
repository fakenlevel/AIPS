package com.shdc.consult.mapper;

import com.shdc.consult.domain.ConsultationTable;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

/**
 * 咨询表Mapper接口
 */
@Mapper
public interface ConsultationTableMapper {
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
