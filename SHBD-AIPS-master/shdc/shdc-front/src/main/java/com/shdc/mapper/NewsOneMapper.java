package com.shdc.mapper;

import com.shdc.common.core.domain.entity.SysUser;
import com.shdc.domain.Log;
import com.shdc.domain.News2;
import com.shdc.domain.News1;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
* @author 26349
* @description 针对表【news(新闻表)】的数据库操作Mapper
* @createDate 2025-07-24 09:19:54
* @Entity generator.domain.News
*/
@Mapper
public interface NewsOneMapper extends BaseMapper<News1> {

    List<News1> getNews0(int area);


    List<News2> getNews(int area);

    void log(Log log);

    String getTile(Long id);
}




