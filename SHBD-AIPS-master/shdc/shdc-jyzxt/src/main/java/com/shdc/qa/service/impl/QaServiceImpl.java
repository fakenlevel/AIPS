package com.shdc.qa.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.qa.mapper.QaMapper;
import com.shdc.qa.domain.Qa;
import com.shdc.qa.service.IQaService;

/**
 * 问答Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
@Service
public class QaServiceImpl implements IQaService 
{
    @Autowired
    private QaMapper qaMapper;

    /**
     * 查询问答
     * 
     * @param qaId 问答主键
     * @return 问答
     */
    @Override
    public Qa selectQaByQaId(Long qaId)
    {
        return qaMapper.selectQaByQaId(qaId);
    }

    /**
     * 查询问答列表
     * 
     * @param qa 问答
     * @return 问答
     */
    @Override
    public List<Qa> selectQaList(Qa qa)
    {
        return qaMapper.selectQaList(qa);
    }

    /**
     * 新增问答
     * 
     * @param qa 问答
     * @return 结果
     */
    @Override
    public int insertQa(Qa qa)
    {
        return qaMapper.insertQa(qa);
    }

    /**
     * 修改问答
     * 
     * @param qa 问答
     * @return 结果
     */
    @Override
    public int updateQa(Qa qa)
    {
        return qaMapper.updateQa(qa);
    }

    /**
     * 批量删除问答
     * 
     * @param qaIds 需要删除的问答主键
     * @return 结果
     */
    @Override
    public int deleteQaByQaIds(Long[] qaIds)
    {
        return qaMapper.deleteQaByQaIds(qaIds);
    }

    /**
     * 删除问答信息
     * 
     * @param qaId 问答主键
     * @return 结果
     */
    @Override
    public int deleteQaByQaId(Long qaId)
    {
        return qaMapper.deleteQaByQaId(qaId);
    }
}
