package com.ndedu.backend.exception;

public class BusinessException extends RuntimeException{
    private Integer code;


    public BusinessException(String message) {
        super(message);
        this.code = code;
    }

    public BusinessException(String message, Integer code) {
        super(message);
        this.code = code;
    }

    public Integer getCode() {
        return code;
    }
    public void setCode(Integer code) {
        this.code = code;
    }
}
