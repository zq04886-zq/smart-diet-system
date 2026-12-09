package com.ndedu.backend.common;

public enum ResultCode {
    //枚举类的第一项必须是枚举项
    SUCCESS(200,"操作成功"),
    ERROR(-1,"操作失败"),
    UNAUTHORIZED(401,"未授权"),
    SYSTEM_ERROR(500,"系统错误");

    private Integer code;
    private String msg;

    ResultCode(Integer code, String msg) {
        this.code = code;
        this.msg = msg;
    }

    public Integer getCode() {
        return code;
    };
    public String getMsg() {
        return msg;
    }
}
