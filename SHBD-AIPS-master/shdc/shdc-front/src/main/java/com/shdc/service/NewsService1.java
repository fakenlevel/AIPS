package com.shdc.service;

import com.shdc.common.core.domain.entity.SysUser;
import com.shdc.domain.News1;
import com.baomidou.mybatisplus.extension.service.IService;
import com.shdc.utils.Result;
import org.springframework.stereotype.Service;

/**
* @author 26349
* @description 针对表【news(新闻表)】的数据库操作Service
* @createDate 2025-07-24 09:19:54
*/
@Service
public interface NewsService1 extends IService<News1> {

    Result getNews0(int area);

    void log(SysUser user,Long id);

}
