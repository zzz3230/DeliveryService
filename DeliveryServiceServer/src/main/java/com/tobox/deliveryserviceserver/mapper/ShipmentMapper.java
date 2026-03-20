package com.tobox.deliveryserviceserver.mapper;

import com.tobox.deliveryserviceserver.dto.response.ShipmentDto;
import com.tobox.deliveryserviceserver.dto.response.ShipmentView;
import com.tobox.deliveryserviceserver.model.CargoType;
import com.tobox.deliveryserviceserver.model.Shipment;
import com.tobox.deliveryserviceserver.model.Status;

import java.sql.ResultSet;
import java.sql.SQLException;

public class ShipmentMapper {
    public static ShipmentDto toDto(Shipment shipment) {
        return new ShipmentDto(
               shipment.getTrackingNumber(),
               shipment.getSenderId(),
               shipment.getRecipientId(),
               shipment.getCurrentStatus(),
               shipment.getWarehouseId()
        );
    }

    public static Shipment mapShipment(ResultSet rs) throws SQLException {

        Shipment shipment = new Shipment();

        shipment.setId(rs.getLong("shipment_id"));
        shipment.setTrackingNumber(rs.getString("tracking_number"));
        shipment.setSenderId(rs.getLong("sender_id"));
        shipment.setRecipientId(rs.getLong("recipient_id"));
        shipment.setWeightKg(rs.getDouble("weight_kg"));
        shipment.setVolumeM3(rs.getDouble("volume_m3"));

        Long cargoTypeId = rs.getObject("cargo_type_id", Long.class);
        if (cargoTypeId != null) {
            shipment.setCargoType(CargoType.DEFAULT);
        }

        shipment.setCreatedAt(rs.getTimestamp("created_at"));

        String status = rs.getString("current_status");
        if (status != null) {
            shipment.setCurrentStatus(Status.valueOf(status));
        }

        shipment.setWarehouseId(rs.getObject("warehouse_id", Long.class));

        return shipment;
    }

    public static ShipmentView mapShipmentView(ResultSet rs) throws SQLException {
        return new ShipmentView(
                rs.getString("trackingNumber"),
                rs.getLong("sender_id"),
                rs.getString("sender_username"),
                rs.getLong("recipient_id"),
                rs.getString("recipient_username"),
                Status.valueOf(rs.getString("current_status")),
                rs.getLong("warehouse_id")
        );
    }
}
