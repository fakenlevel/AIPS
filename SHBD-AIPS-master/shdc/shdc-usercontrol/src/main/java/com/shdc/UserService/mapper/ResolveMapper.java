package com.shdc.UserService.mapper;

import java.util.List;
import com.shdc.UserService.domain.Resolve;

/**
 * 反馈处理Mapper接口
 * 
 * @author CaoDu
 * @date 2025-05-22
 */
public interface ResolveMapper 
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
     * 删除反馈处理
     * 
     * @param fdId 反馈处理主键
     * @return 结果
     */
    public int deleteResolveByFdId(Long fdId);

    /**
     * 批量删除反馈处理
     * 
     * @param fdIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteResolveByFdIds(Long[] fdIds);
}
