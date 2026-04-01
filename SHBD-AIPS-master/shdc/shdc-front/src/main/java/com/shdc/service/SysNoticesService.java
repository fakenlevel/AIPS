package com.shdc.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.shdc.domain.SysNotices;
import com.shdc.utils.Result;
import org.springframework.stereotype.Service;

/**
* @author 26349
* @description 针对表【sys_notices(通知表)】的数据库操作Service
* @createDate 2025-05-23 11:21:41
*/
@Service
public interface SysNoticesService extends IService<SysNotices> {

    Result selectTitlesWithUpdateTime();

    Result selectById(Long id);
}
