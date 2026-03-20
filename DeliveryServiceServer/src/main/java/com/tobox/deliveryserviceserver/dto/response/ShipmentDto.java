package com.tobox.deliveryserviceserver.dto.response;

import com.tobox.deliveryserviceserver.model.Status;
import lombok.AllArgsConstructor;
import lombok.Data;

@AllArgsConstructor
@Data
public class ShipmentDto {
    private String trackingNumber;
    private Long senderUserId;
    private Long recipientUserId;
    private Status currentStatus;
    private Long warehouseId;
}
