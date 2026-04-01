package com.shdc.controller;


import com.shdc.common.core.domain.entity.SysUser;
import com.shdc.common.core.domain.model.LoginUser;
import com.shdc.framework.web.service.TokenService;
import com.shdc.service.NewsService1;
import com.shdc.utils.OSSUtil;
import com.shdc.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/newsportal")
@CrossOrigin
public class NewsController1 {

    @Autowired
    private NewsService1 newsService1;
    @Autowired
    private TokenService tokenService;

    @GetMapping("/getNews/{area}")
    public Result getNews(@PathVariable int area){
        Result result= newsService1.getNews0(area);
        return result;
    }

    @PostMapping("/log/{id}")
    public Result log(@PathVariable Long id,HttpServletRequest r){
        SysUser user = tokenService.getLoginUser(r).getUser();
        newsService1.log(user,id);
        return Result.ok("插入日志成功");
    }
}
