package com.ndedu.backend.controller;

import com.ndedu.backend.DTO.command.UserLoginCommandDTO;
import com.ndedu.backend.DTO.response.UserLoginResponseDTO;
import com.ndedu.backend.common.Result;
import com.ndedu.backend.entity.SysUser;
import com.ndedu.backend.service.SysUserService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private SysUserService sysUserService;

    @GetMapping("/test")
    public String test(){
        return "test";
    }

    @PostMapping("/login")
    public Result<?> login(@Valid @RequestBody UserLoginCommandDTO request) {
        System.out.println(request.getUsername());
        System.out.println(request.getPassword());
        UserLoginResponseDTO responseDTO = sysUserService.login(request.getUsername(), request.getPassword());
        return Result.ok(responseDTO);
    }

    @PutMapping("/profile")
    public Result<?> updateProfile(@RequestBody SysUser user) {
       Long userId = getCurrentUserId();
       user.setId(userId);
       sysUserService.upadateProfile(user);
       return Result.ok("修改成功");
    }

    @PostMapping("/change-password")
    public Result<?> changePassword(@Valid @RequestBody ChangePasswordRequest request) {
        Long userId = getCurrentUserId();
        sysUserService.changePassword(userId, request.getOldPassword(), request.getNewPassword());
        return Result.ok("密码修改成功");
    }

    @Data
    private static class ChangePasswordRequest{
        @NotBlank(message = "旧密码不能为空")
        private String oldPassword;
        @NotBlank(message = "新密码不能为空")
        private String newPassword;
    }


    //获取用户id
    private Long getCurrentUserId() {
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        return (Long) principal;
    }
}
