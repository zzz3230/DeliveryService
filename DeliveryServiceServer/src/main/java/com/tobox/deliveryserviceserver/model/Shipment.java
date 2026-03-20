package com.tobox.deliveryserviceserver.model;

import lombok.Data;

import java.sql.Timestamp;
import java.util.Calendar;

@Data
public class Shipment {
    private Long id;
    private String trackingNumber;
    private Long senderId;
    private Long recipientId;
    private double weightKg;
    private double volumeM3;
    private CargoType cargoType;
    private Timestamp createdAt;
    private Status currentStatus;
    private Long warehouseId;
}
