package com.shdc.policy.service;

import java.util.List;
import com.shdc.policy.domain.Policy;

/**
 * 政策查询Service接口
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
public interface IPolicyService 
{
    /**
     * 查询政策查询
     * 
     * @param policyId 政策查询主键
     * @return 政策查询
     */
    public Policy selectPolicyByPolicyId(Long policyId);

    /**
     * 查询政策查询列表
     * 
     * @param policy 政策查询
     * @return 政策查询集合
     */
    public List<Policy> selectPolicyList(Policy policy);

    /**
     * 新增政策查询
     * 
     * @param policy 政策查询
     * @return 结果
     */
    public int insertPolicy(Policy policy);

    /**
     * 修改政策查询
     * 
     * @param policy 政策查询
     * @return 结果
     */
    public int updatePolicy(Policy policy);

    /**
     * 批量删除政策查询
     * 
     * @param policyIds 需要删除的政策查询主键集合
     * @return 结果
     */
    public int deletePolicyByPolicyIds(Long[] policyIds);

    /**
     * 删除政策查询信息
     * 
     * @param policyId 政策查询主键
     * @return 结果
     */
    public int deletePolicyByPolicyId(Long policyId);
}
