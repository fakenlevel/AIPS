package com.shdc.policy.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.policy.mapper.PolicyMapper;
import com.shdc.policy.domain.Policy;
import com.shdc.policy.service.IPolicyService;

/**
 * 政策查询Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-05-26
 */
@Service
public class PolicyServiceImpl implements IPolicyService 
{
    @Autowired
    private PolicyMapper policyMapper;

    /**
     * 查询政策查询
     * 
     * @param policyId 政策查询主键
     * @return 政策查询
     */
    @Override
    public Policy selectPolicyByPolicyId(Long policyId)
    {
        return policyMapper.selectPolicyByPolicyId(policyId);
    }

    /**
     * 查询政策查询列表
     * 
     * @param policy 政策查询
     * @return 政策查询
     */
    @Override
    public List<Policy> selectPolicyList(Policy policy)
    {
        return policyMapper.selectPolicyList(policy);
    }

    /**
     * 新增政策查询
     * 
     * @param policy 政策查询
     * @return 结果
     */
    @Override
    public int insertPolicy(Policy policy)
    {
        return policyMapper.insertPolicy(policy);
    }

    /**
     * 修改政策查询
     * 
     * @param policy 政策查询
     * @return 结果
     */
    @Override
    public int updatePolicy(Policy policy)
    {
        return policyMapper.updatePolicy(policy);
    }

    /**
     * 批量删除政策查询
     * 
     * @param policyIds 需要删除的政策查询主键
     * @return 结果
     */
    @Override
    public int deletePolicyByPolicyIds(Long[] policyIds)
    {
        return policyMapper.deletePolicyByPolicyIds(policyIds);
    }

    /**
     * 删除政策查询信息
     * 
     * @param policyId 政策查询主键
     * @return 结果
     */
    @Override
    public int deletePolicyByPolicyId(Long policyId)
    {
        return policyMapper.deletePolicyByPolicyId(policyId);
    }
}
