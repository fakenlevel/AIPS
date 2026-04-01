package com.shdc.controller;

import com.shdc.service.AnnouncementService;
import com.shdc.utils.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/acPortal")
@CrossOrigin
public class AcPortalController {

    @Autowired
    private AnnouncementService announcementService;

    @GetMapping("/getAcTitle")
    public Result getAnnouncement(){
        Result result=announcementService.getActitle();
        return result;
    }

    @GetMapping("/getAcDetail/{id}")
    public Result getAcDetail(@PathVariable Long id){
        Result result=announcementService.getAcDetail(id);
        return result;
    }

}
