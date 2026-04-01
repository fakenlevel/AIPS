package com.shdc.service;

import java.util.List;
import com.shdc.domain.HealthData;

/**
 * 健康数据Service接口
 * 
 * @author ruoyi
 * @date 2025-05-24
 */
public interface IHealthDataService 
{
    /**
     * 查询健康数据
     * 
     * @param id 健康数据主键
     * @return 健康数据
     */
    public HealthData selectHealthDataById(Long id);

    /**
     * 查询健康数据列表
     * 
     * @param healthData 健康数据
     * @return 健康数据集合
     */
    public List<HealthData> selectHealthDataList(HealthData healthData);

    /**
     * 新增健康数据
     * 
     * @param healthData 健康数据
     * @return 结果
     */
    public int insertHealthData(HealthData healthData);

    /**
     * 修改健康数据
     * 
     * @param healthData 健康数据
     * @return 结果
     */
    public int updateHealthData(HealthData healthData);

    /**
     * 批量删除健康数据
     * 
     * @param ids 需要删除的健康数据主键集合
     * @return 结果
     */
    public int deleteHealthDataByIds(Long[] ids);

    /**
     * 删除健康数据信息
     * 
     * @param id 健康数据主键
     * @return 结果
     */
    public int deleteHealthDataById(Long id);
}
