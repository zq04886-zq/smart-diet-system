package com.ndedu.backend.controller;


import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.common.Result;
import com.ndedu.backend.entity.DietPlan;
import com.ndedu.backend.entity.UserHealthProfile;
import com.ndedu.backend.service.UserHealthProfileService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/health-profile")
public class UserHealthProfileController {
    @Autowired
    private UserHealthProfileService userHealthProfileService;

    @GetMapping("/list")
    public Result<Page<UserHealthProfile>> list(
            @RequestParam(defaultValue = "1") Integer pageNum,
    @RequestParam(defaultValue = "10") Integer pageSize
    ){
        Page<UserHealthProfile> page = new Page<>(pageNum, pageSize);
        Page<UserHealthProfile> result = userHealthProfileService.list(page);
        return Result.ok(result);
    }

    @GetMapping("/mine")
    public Result<UserHealthProfile> getMine(){
        Long userId = getCurrentUserId();
        UserHealthProfile profile = userHealthProfileService.getByUserId(userId);
        return Result.ok(profile);
    }

    @PostMapping("/mine")
    public Result<?> saveMine(@RequestBody UserHealthProfile profile){
        profile.setUserId(getCurrentUserId());
        userHealthProfileService.saveOrUpdateProfile(profile);
        return Result.ok("保存成功");
    }

    //获取用户id
    private Long getCurrentUserId() {
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        return (Long) principal;
    }

}
