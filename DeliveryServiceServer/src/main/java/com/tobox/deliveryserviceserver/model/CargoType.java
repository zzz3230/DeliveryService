package com.tobox.deliveryserviceserver.model;
import io.swagger.v3.oas.annotations.media.Schema;

@Schema(enumAsRef = true)
public enum CargoType {
    DEFAULT

    ;

    public Long getId() {
        return 1L;
    }
}
