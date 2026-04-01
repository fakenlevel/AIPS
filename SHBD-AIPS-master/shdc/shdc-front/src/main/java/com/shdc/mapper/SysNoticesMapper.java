package com.shdc.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.shdc.domain.NoticeTitleDTO;
import com.shdc.domain.SysNotices;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
* @author 26349
* @description 针对表【sys_notices(通知表)】的数据库操作Mapper
* @createDate 2025-05-23 11:21:41
* @Entity com.ruoyi.domain.SysNotices
*/
@Mapper
public interface SysNoticesMapper extends BaseMapper<SysNotices> {
List<NoticeTitleDTO> selectTitlesWithUpdateTime();
SysNotices selectById(Long id);

}




