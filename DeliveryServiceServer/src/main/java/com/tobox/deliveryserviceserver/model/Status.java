package com.tobox.deliveryserviceserver.model;

import io.swagger.v3.oas.annotations.media.Schema;

@Schema(enumAsRef = true)
public enum Status {
    WAITING_PICKUP,
    PICKED_UP,
    INBOUND_TO_WAREHOUSE,
    AT_WAREHOUSE,
    OUT_FOR_DELIVERY,
    COURIER_DELIVERY,
    DELIVERED
}
