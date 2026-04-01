package com.shdc.controller;


import com.shdc.service.SysNoticesService;
import com.shdc.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/portal")
@CrossOrigin
public class PortalController {
    @Autowired
  private SysNoticesService sysNoticesService;

    @GetMapping("/findTitlesWithUpdateTime")
    public Result findAllTitle(){
        Result result=sysNoticesService.selectTitlesWithUpdateTime();
        return result;
    }

    @GetMapping("/detail/{id}")
    public Result findAllById(@PathVariable Long id) {
        Result result = sysNoticesService.selectById(id);
        return result;
    }

}
