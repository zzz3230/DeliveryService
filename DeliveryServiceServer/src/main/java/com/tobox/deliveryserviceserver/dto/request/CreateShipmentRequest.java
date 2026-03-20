package com.tobox.deliveryserviceserver.dto.request;

import lombok.Data;

@Data
public class CreateShipmentRequest {
    private double weight;
    private double volume;
    private String recipientUsername;
    private Long warehouseId;
}
