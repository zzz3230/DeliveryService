package com.tobox.deliveryserviceserver.exceptions;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.ToString;

import java.util.List;

public class InvalidFieldsValueException extends ClientException {

    Dto dto;

    @AllArgsConstructor
    public static class Dto extends ClientException.Dto {
        public List<Entry> errors;
    }

    @ToString
    @Data
    @AllArgsConstructor
    public static class Entry {
        String fieldName;
        String errorCode;
        String errorMessage;
    }

    @Override
    public Dto getDto() {
        return dto;
    }

    private static String errorsToString(List<Entry> errors) {
        StringBuilder builder = new StringBuilder();
        for (Entry entry : errors) {
            builder.append(entry.toString());
            builder.append("\n");
        }
        return builder.toString();
    }

    public List<Entry> getErrors() {
        return dto.errors;
    }

    public InvalidFieldsValueException(List<Entry> errors) {
        super(errorsToString(errors), "INVALID_FIELDS_VALUE");
        this.dto = new Dto(errors);
    }
}
