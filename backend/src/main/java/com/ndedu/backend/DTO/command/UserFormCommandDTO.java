package com.ndedu.backend.DTO.command;
// 用户创建请求参数实体

import com.ndedu.backend.entity.SysUser;
import lombok.Data;

@Data
public class UserFormCommandDTO {
    private SysUser user;
    private String roleKey;
}
