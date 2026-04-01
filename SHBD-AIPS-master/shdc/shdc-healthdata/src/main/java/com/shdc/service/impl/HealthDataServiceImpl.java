package com.shdc.service.impl;

import java.util.List;
import com.shdc.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.mapper.HealthDataMapper;
import com.shdc.domain.HealthData;
import com.shdc.service.IHealthDataService;

/**
 * 健康数据Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-05-24
 */
@Service
public class HealthDataServiceImpl implements IHealthDataService 
{
    @Autowired
    private HealthDataMapper healthDataMapper;

    /**
     * 查询健康数据
     * 
     * @param id 健康数据主键
     * @return 健康数据
     */
    @Override
    public HealthData selectHealthDataById(Long id)
    {
        return healthDataMapper.selectHealthDataById(id);
    }

    /**
     * 查询健康数据列表
     * 
     * @param healthData 健康数据
     * @return 健康数据
     */
    @Override
    public List<HealthData> selectHealthDataList(HealthData healthData)
    {
        return healthDataMapper.selectHealthDataList(healthData);
    }

    /**
     * 新增健康数据
     * 
     * @param healthData 健康数据
     * @return 结果
     */
    @Override
    public int insertHealthData(HealthData healthData)
    {
        healthData.setCreateTime(DateUtils.getNowDate());
        return healthDataMapper.insertHealthData(healthData);
    }

    /**
     * 修改健康数据
     * 
     * @param healthData 健康数据
     * @return 结果
     */
    @Override
    public int updateHealthData(HealthData healthData)
    {
        return healthDataMapper.updateHealthData(healthData);
    }

    /**
     * 批量删除健康数据
     * 
     * @param ids 需要删除的健康数据主键
     * @return 结果
     */
    @Override
    public int deleteHealthDataByIds(Long[] ids)
    {
        return healthDataMapper.deleteHealthDataByIds(ids);
    }

    /**
     * 删除健康数据信息
     * 
     * @param id 健康数据主键
     * @return 结果
     */
    @Override
    public int deleteHealthDataById(Long id)
    {
        return healthDataMapper.deleteHealthDataById(id);
    }
}
