package com.tobox.deliveryserviceserver.model;

import lombok.Data;

@Data
public class Warehouse {
    private Long id;
    private String name;
    private String address;
    private Long responsibleStaffId;
}
