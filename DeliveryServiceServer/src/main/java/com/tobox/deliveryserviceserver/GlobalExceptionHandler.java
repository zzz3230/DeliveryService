package com.tobox.deliveryserviceserver;

import com.tobox.deliveryserviceserver.exceptions.ClientException;
import com.tobox.deliveryserviceserver.exceptions.InvalidFieldsValueException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.HashMap;
import java.util.Map;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(InvalidFieldsValueException.class)
    public ResponseEntity<?> handleInvalidFieldsValueException(InvalidFieldsValueException e) {

        Map<String, Object> body = new HashMap<>();
        body.put("error", e.getDto().exceptionCode);
        body.put("message", e.getMessage());
        body.put("payload", e.getDto());

        return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(body);
    }

    @ExceptionHandler(ClientException.class)
    public ResponseEntity<?> clientException(InvalidFieldsValueException e) {

        Map<String, Object> body = new HashMap<>();
        body.put("error", e.getDto().exceptionCode);
        body.put("message", e.getMessage());
        body.put("payload", e.getDto());

        return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(body);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<?> handleException(Exception ex) {

        Map<String, Object> body = new HashMap<>();
        body.put("error", ex.getClass().getSimpleName());
        body.put("message", ex.getMessage());

        return ResponseEntity
                .status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(body);
    }

}