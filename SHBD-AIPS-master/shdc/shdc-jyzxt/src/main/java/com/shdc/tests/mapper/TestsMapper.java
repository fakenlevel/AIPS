package com.shdc.tests.mapper;

import java.util.List;
import com.shdc.tests.domain.Tests;

/**
 * 测试信息Mapper接口
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
public interface TestsMapper 
{
    /**
     * 查询测试信息
     * 
     * @param testId 测试信息主键
     * @return 测试信息
     */
    public Tests selectTestsByTestId(Long testId);

    /**
     * 查询测试信息列表
     * 
     * @param tests 测试信息
     * @return 测试信息集合
     */
    public List<Tests> selectTestsList(Tests tests);

    /**
     * 新增测试信息
     * 
     * @param tests 测试信息
     * @return 结果
     */
    public int insertTests(Tests tests);

    /**
     * 修改测试信息
     * 
     * @param tests 测试信息
     * @return 结果
     */
    public int updateTests(Tests tests);

    /**
     * 删除测试信息
     * 
     * @param testId 测试信息主键
     * @return 结果
     */
    public int deleteTestsByTestId(Long testId);

    /**
     * 批量删除测试信息
     * 
     * @param testIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteTestsByTestIds(Long[] testIds);
}
