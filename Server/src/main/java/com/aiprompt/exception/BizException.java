package com.aiprompt.exception;

import lombok.Getter;
import lombok.Setter;

/**
 * 业务异常
 */
@Setter
public class BizException extends RuntimeException {

    @Getter
    private int code;
    private String message;

    public BizException(int code, String message) {
        super(message);
        this.code = code;
        this.message = message;
    }

    public BizException(String message) {
        super(message);
        this.code = 400;
        this.message = message;
    }

    @Override
    public String getMessage() {
        return message;
    }

}
