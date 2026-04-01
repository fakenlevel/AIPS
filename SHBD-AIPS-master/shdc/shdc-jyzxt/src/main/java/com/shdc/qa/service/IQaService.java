package com.shdc.qa.service;

import java.util.List;
import com.shdc.qa.domain.Qa;

/**
 * 问答Service接口
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
public interface IQaService 
{
    /**
     * 查询问答
     * 
     * @param qaId 问答主键
     * @return 问答
     */
    public Qa selectQaByQaId(Long qaId);

    /**
     * 查询问答列表
     * 
     * @param qa 问答
     * @return 问答集合
     */
    public List<Qa> selectQaList(Qa qa);

    /**
     * 新增问答
     * 
     * @param qa 问答
     * @return 结果
     */
    public int insertQa(Qa qa);

    /**
     * 修改问答
     * 
     * @param qa 问答
     * @return 结果
     */
    public int updateQa(Qa qa);

    /**
     * 批量删除问答
     * 
     * @param qaIds 需要删除的问答主键集合
     * @return 结果
     */
    public int deleteQaByQaIds(Long[] qaIds);

    /**
     * 删除问答信息
     * 
     * @param qaId 问答主键
     * @return 结果
     */
    public int deleteQaByQaId(Long qaId);
}
