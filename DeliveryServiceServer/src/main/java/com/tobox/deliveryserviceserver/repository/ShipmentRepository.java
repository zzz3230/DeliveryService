package com.tobox.deliveryserviceserver.repository;

import com.tobox.deliveryserviceserver.dto.response.ShipmentView;
import com.tobox.deliveryserviceserver.mapper.ShipmentMapper;
import com.tobox.deliveryserviceserver.model.Shipment;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ShipmentRepository {
    private final JdbcTemplate jdbcTemplate;

    public ShipmentRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Shipment getById(Long id) {
        return jdbcTemplate.queryForObject("SELECT * FROM shipments WHERE shipment_id = ?",
                (r,n) -> ShipmentMapper.mapShipment(r), id);
    }

    public Shipment getByTrackingNumber(String trackingNumber) {
        return jdbcTemplate.queryForObject("SELECT * FROM shipments WHERE tracking_number = ?",
                (r,n) -> ShipmentMapper.mapShipment(r), trackingNumber);
    }

    public List<Shipment> getBySenderId(Long senderId) {
        return jdbcTemplate.query("SELECT * FROM shipments WHERE sender_id = ?",
                (r,n) -> ShipmentMapper.mapShipment(r), senderId);
    }

    public List<Shipment> getByRecipientId(Long recipientId) {
        return jdbcTemplate.query("SELECT * FROM shipments WHERE recipient_id = ?",
                (r,n) -> ShipmentMapper.mapShipment(r), recipientId);
    }

    public List<ShipmentView> getViewByParticipantId(Long userId) {
        return jdbcTemplate.query("""
                SELECT
                    tracking_number,
                    sender_id,
                    sender.username as sender_username,
                    recipient_id,
                    recipient.username as recipient_username,
                    cargo_type_id,
                    shipments.created_at as created_at,
                    current_status,
                    warehouse_id
                    FROM shipments
                JOIN users sender ON shipments.sender_id = sender.user_id
                JOIN users recipient ON shipments.recipient_id = recipient.user_id
                WHERE recipient_id = ? OR sender_id = ?
                """,
                (r,n) -> ShipmentMapper.mapShipmentView(r), userId, userId);
    }

    public Long createShipment(Shipment shipment) {
        return jdbcTemplate.queryForObject(
            """
                INSERT INTO shipments(
                                      tracking_number,
                                      sender_id,
                                      recipient_id,
                                      weight_kg,
                                      volume_m3,
                                      cargo_type_id,
                                      created_at,
                                      current_status,
                                      warehouse_id
                                      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
                RETURNING shipment_id
                """,
                Long.class,
                shipment.getTrackingNumber(),
                shipment.getSenderId(),
                shipment.getRecipientId(),
                shipment.getWeightKg(),
                shipment.getVolumeM3(),
                shipment.getCargoType().getId(),
                shipment.getCreatedAt(),
                shipment.getCurrentStatus().name(),
                shipment.getWarehouseId()
        );
    }
}
