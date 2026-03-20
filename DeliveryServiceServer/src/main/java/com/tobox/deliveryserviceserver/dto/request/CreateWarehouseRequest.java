package com.tobox.deliveryserviceserver.dto.request;

import lombok.Data;

@Data
public class CreateWarehouseRequest {
    private String warehouseName;
    private String address;
}
