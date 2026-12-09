package com.ndedu.backend.common;

import lombok.Data;

@Data
public class Result<T> {
    private Integer code;

    private String message;

    private T data;

    public static <T> Result<T> ok(){
        Result<T> result=new Result<>();
        result.setCode(ResultCode.SUCCESS.getCode());
        result.setMessage(ResultCode.SUCCESS.getMsg());
        return result;
    }

    public static <T> Result<T> ok(T data){
        Result<T> result=ok();
        result.setData(data);
        return result;
    }

    public static <T> Result<T> error(){
        Result<T> result=new Result<>();
        result.setCode(ResultCode.ERROR.getCode());
        result.setMessage(ResultCode.ERROR.getMsg());
        return result;
    }

    public static <T> Result<T> error(Integer code,String message,T data){
        Result<T> result=new Result<>();
        result.setCode(code);
        result.setMessage(message);
        result.setData(data);
        return result;
    }
}
