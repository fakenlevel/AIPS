package com.shdc.UserService.service;

import java.util.List;
import com.shdc.UserService.domain.Resolve;

/**
 * 反馈处理Service接口
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
public interface IResolveService 
{
    /**
     * 查询反馈处理
     * 
     * @param fdId 反馈处理主键
     * @return 反馈处理
     */
    public Resolve selectResolveByFdId(Long fdId);

    /**
     * 查询反馈处理列表
     * 
     * @param resolve 反馈处理
     * @return 反馈处理集合
     */
    public List<Resolve> selectResolveList(Resolve resolve);

    /**
     * 新增反馈处理
     * 
     * @param resolve 反馈处理
     * @return 结果
     */
    public int insertResolve(Resolve resolve);

    /**
     * 修改反馈处理
     * 
     * @param resolve 反馈处理
     * @return 结果
     */
    public int updateResolve(Resolve resolve);

    /**
     * 批量删除反馈处理
     * 
     * @param fdIds 需要删除的反馈处理主键集合
     * @return 结果
     */
    public int deleteResolveByFdIds(Long[] fdIds);

    /**
     * 删除反馈处理信息
     * 
     * @param fdId 反馈处理主键
     * @return 结果
     */
    public int deleteResolveByFdId(Long fdId);
}
