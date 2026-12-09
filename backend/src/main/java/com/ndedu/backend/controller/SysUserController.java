package com.ndedu.backend.controller;


import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.DTO.command.UserFormCommandDTO;
import com.ndedu.backend.common.Result;
import com.ndedu.backend.entity.SysUser;
import com.ndedu.backend.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/user")
public class SysUserController {

    @Autowired
    private SysUserService sysUserService;

    @GetMapping("/list")
    public Result<Page<SysUser>> list(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) Integer status
    ){
        //构建分页对象，设置当前页和每页数量
        Page<SysUser> page = new Page<>(pageNum, pageSize);
        Page<SysUser> result = sysUserService.listUsers(page, keyword, status);
        return Result.ok(result);
    }

    @PostMapping
    public Result<?> addUser(@RequestBody UserFormCommandDTO request){
      System.out.println(request.getUser());
      System.out.println(request.getRoleKey());
      sysUserService.addUser(request.getUser(), request.getRoleKey());
      return Result.ok("添加成功");
    }

    @PutMapping
    public Result<?> updateUser(@RequestBody UserFormCommandDTO request){
        sysUserService.updateUser(request.getUser(), request.getRoleKey());
        return Result.ok("更新成功");
    }

    @DeleteMapping("/{id}")
    public Result<?> deleteUser(@PathVariable Long id){
        sysUserService.deleteUser(id);
        return Result.ok("删除成功");
    }

    @PostMapping("/resetPassword/{id}")
    public Result<?> resetPassword(@PathVariable Long id){
        sysUserService.resetPassword(id);
        return Result.ok("密码重置成功");
    }
}
