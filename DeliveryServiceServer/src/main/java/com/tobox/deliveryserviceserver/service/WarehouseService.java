package com.tobox.deliveryserviceserver.service;

import com.tobox.deliveryserviceserver.dto.request.CreateWarehouseRequest;
import com.tobox.deliveryserviceserver.dto.response.WarehouseDto;
import com.tobox.deliveryserviceserver.model.Warehouse;
import com.tobox.deliveryserviceserver.repository.WarehouseRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class WarehouseService {

    WarehouseRepository warehouseRepository;

    public WarehouseService(WarehouseRepository warehouseRepository) {
        this.warehouseRepository = warehouseRepository;
    }

    public List<WarehouseDto> getAll() {
        return warehouseRepository.getAll();
    }

    public WarehouseDto createWarehouse(CreateWarehouseRequest createRequest, Long responsibleUserId) {
        Warehouse warehouse = new Warehouse();
        warehouse.setName(createRequest.getWarehouseName());
        warehouse.setAddress(createRequest.getAddress());
        warehouse.setResponsibleStaffId(responsibleUserId);

        Long id = warehouseRepository.createWarehouse(warehouse);

        return new WarehouseDto(
                id, warehouse.getName(), warehouse.getAddress()
        );
    }
}
