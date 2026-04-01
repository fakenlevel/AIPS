package com.shdc.tests.service.impl;

import java.util.List;
import com.shdc.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.tests.mapper.TestsMapper;
import com.shdc.tests.domain.Tests;
import com.shdc.tests.service.ITestsService;

/**
 * 测试信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-07-29
 */
@Service
public class TestsServiceImpl implements ITestsService 
{
    @Autowired
    private TestsMapper testsMapper;

    /**
     * 查询测试信息
     * 
     * @param testId 测试信息主键
     * @return 测试信息
     */
    @Override
    public Tests selectTestsByTestId(Long testId)
    {
        return testsMapper.selectTestsByTestId(testId);
    }

    /**
     * 查询测试信息列表
     * 
     * @param tests 测试信息
     * @return 测试信息
     */
    @Override
    public List<Tests> selectTestsList(Tests tests)
    {
        return testsMapper.selectTestsList(tests);
    }

    /**
     * 新增测试信息
     * 
     * @param tests 测试信息
     * @return 结果
     */
    @Override
    public int insertTests(Tests tests)
    {
        tests.setCreateTime(DateUtils.getNowDate());
        return testsMapper.insertTests(tests);
    }

    /**
     * 修改测试信息
     * 
     * @param tests 测试信息
     * @return 结果
     */
    @Override
    public int updateTests(Tests tests)
    {
        return testsMapper.updateTests(tests);
    }

    /**
     * 批量删除测试信息
     * 
     * @param testIds 需要删除的测试信息主键
     * @return 结果
     */
    @Override
    public int deleteTestsByTestIds(Long[] testIds)
    {
        return testsMapper.deleteTestsByTestIds(testIds);
    }

    /**
     * 删除测试信息信息
     * 
     * @param testId 测试信息主键
     * @return 结果
     */
    @Override
    public int deleteTestsByTestId(Long testId)
    {
        return testsMapper.deleteTestsByTestId(testId);
    }
}
