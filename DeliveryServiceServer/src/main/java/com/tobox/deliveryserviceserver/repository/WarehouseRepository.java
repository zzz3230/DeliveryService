package com.tobox.deliveryserviceserver.repository;

import com.tobox.deliveryserviceserver.dto.request.CreateWarehouseRequest;
import com.tobox.deliveryserviceserver.dto.response.WarehouseDto;
import com.tobox.deliveryserviceserver.model.Warehouse;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class WarehouseRepository {
    private final JdbcTemplate jdbc;

    public WarehouseRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public List<WarehouseDto> getAll() {
        return jdbc.query("SELECT warehouse_id, name, address FROM warehouses",
                (row, rowNum) -> {
            return new WarehouseDto(
                    row.getObject("warehouse_id", Long.class),
                    row.getObject("name", String.class),
                    row.getObject("address", String.class)
            );
        });
    }

    public Long createWarehouse(Warehouse warehouse) {
        return jdbc.queryForObject(
                "INSERT INTO warehouses(name, address, responsible_staff_id) VALUES (?, ?, ?)" +
                        "RETURNING warehouse_id",
                Long.class,
                warehouse.getName(), warehouse.getAddress(), warehouse.getResponsibleStaffId()
        );
    }

    public Boolean existsById(Long id) {
        return jdbc.queryForObject("""
                       SELECT EXISTS (
                           SELECT 1 FROM warehouses WHERE warehouse_id = ?
                       )
            """,
                Boolean.class,
                id
        );
    }
}
