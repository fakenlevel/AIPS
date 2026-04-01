package com.shdc.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.shdc.common.core.domain.entity.SysUser;
import com.shdc.domain.Log;
import com.shdc.domain.News2;
import com.shdc.domain.News1;
import com.shdc.service.NewsService1;
import com.shdc.mapper.NewsOneMapper;
import com.shdc.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author 26349
* @description 针对表【news(新闻表)】的数据库操作Service实现
* @createDate 2025-07-24 09:19:54
*/
@Service
public class NewsService1Impl1 extends ServiceImpl<NewsOneMapper, News1>
    implements NewsService1 {

    @Autowired
    private NewsOneMapper newsOneMapper;

    @Override
    public Result getNews0(int area) {
        List<News2> newsdata = newsOneMapper.getNews(area);

        return Result.ok(newsdata);
    }

    @Override
    public void log(SysUser user,Long id) {
        Log log = new Log();
        log.setUsername(user.getUserName());
        log.setUserId(user.getUserId());
        log.setNewsId(id);
        log.setNewsTitle(newsOneMapper.getTile(id));
        newsOneMapper.log(log);
    }
}




