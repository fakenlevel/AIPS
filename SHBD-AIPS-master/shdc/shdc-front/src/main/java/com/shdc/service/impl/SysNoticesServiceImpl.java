package com.shdc.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.shdc.domain.NoticeTitleDTO;
import com.shdc.domain.SysNotices;
import com.shdc.mapper.SysNoticesMapper;
import com.shdc.service.SysNoticesService;
import com.shdc.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author 26349
* @description 针对表【sys_notices(通知表)】的数据库操作Service实现
* @createDate 2025-05-23 11:21:41
*/
@Service
public class SysNoticesServiceImpl extends ServiceImpl<SysNoticesMapper, SysNotices>
    implements SysNoticesService{

    @Autowired
    private  SysNoticesMapper sysNoticesMapper;
    @Override
    public Result selectTitlesWithUpdateTime() {

        List<NoticeTitleDTO> title = sysNoticesMapper.selectTitlesWithUpdateTime();

        return Result.ok(title);
    }

    @Override
    public Result selectById(Long id) {
        SysNotices sysNotices = sysNoticesMapper.selectById(id);
        return Result.ok(sysNotices);
    }
}




