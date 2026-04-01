package com.shdc.UserService.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.UserService.mapper.ResolveMapper;
import com.shdc.UserService.domain.Resolve;
import com.shdc.UserService.service.IResolveService;

/**
 * 反馈处理Service业务层处理
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
@Service
public class ResolveServiceImpl implements IResolveService 
{
    @Autowired
    private ResolveMapper resolveMapper;

    /**
     * 查询反馈处理
     * 
     * @param fdId 反馈处理主键
     * @return 反馈处理
     */
    @Override
    public Resolve selectResolveByFdId(Long fdId)
    {
        return resolveMapper.selectResolveByFdId(fdId);
    }

    /**
     * 查询反馈处理列表
     * 
     * @param resolve 反馈处理
     * @return 反馈处理
     */
    @Override
    public List<Resolve> selectResolveList(Resolve resolve)
    {
        return resolveMapper.selectResolveList(resolve);
    }

    /**
     * 新增反馈处理
     * 
     * @param resolve 反馈处理
     * @return 结果
     */
    @Override
    public int insertResolve(Resolve resolve)
    {
        return resolveMapper.insertResolve(resolve);
    }

    /**
     * 修改反馈处理
     * 
     * @param resolve 反馈处理
     * @return 结果
     */
    @Override
    public int updateResolve(Resolve resolve)
    {
        return resolveMapper.updateResolve(resolve);
    }

    /**
     * 批量删除反馈处理
     * 
     * @param fdIds 需要删除的反馈处理主键
     * @return 结果
     */
    @Override
    public int deleteResolveByFdIds(Long[] fdIds)
    {
        return resolveMapper.deleteResolveByFdIds(fdIds);
    }

    /**
     * 删除反馈处理信息
     * 
     * @param fdId 反馈处理主键
     * @return 结果
     */
    @Override
    public int deleteResolveByFdId(Long fdId)
    {
        return resolveMapper.deleteResolveByFdId(fdId);
    }
}
