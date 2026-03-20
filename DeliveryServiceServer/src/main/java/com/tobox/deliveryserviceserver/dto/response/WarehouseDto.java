package com.tobox.deliveryserviceserver.dto.response;

import lombok.AllArgsConstructor;
import lombok.Data;

@AllArgsConstructor
@Data
public class WarehouseDto {
    private Long id;
    private String name;
    private String address;
}
