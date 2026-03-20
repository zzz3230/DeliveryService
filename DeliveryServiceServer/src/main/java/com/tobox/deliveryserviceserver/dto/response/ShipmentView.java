package com.tobox.deliveryserviceserver.dto.response;

import com.tobox.deliveryserviceserver.model.Status;
import lombok.AllArgsConstructor;
import lombok.Data;

@AllArgsConstructor
@Data
public class ShipmentView {
    private String trackingNumber;
    private Long senderUserId;
    private String senderUsername;
    private Long recipientUserId;
    private String recipientUsername;
    private Status currentStatus;
    private Long warehouseId;
}
