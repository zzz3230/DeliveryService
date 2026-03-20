package com.tobox.deliveryserviceserver.exceptions;

public abstract class ClientException extends RuntimeException {

    private Dto dto;
    public Dto getDto(){
        return dto;
    }

    public static class Dto {
        public String exceptionCode;
    }

    public ClientException(String message, String exceptionCode) {
        super(message);
        dto = new Dto();
        dto.exceptionCode = exceptionCode;
    }
}
