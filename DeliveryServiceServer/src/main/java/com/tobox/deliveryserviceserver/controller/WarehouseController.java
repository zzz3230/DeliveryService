package com.tobox.deliveryserviceserver.controller;


import com.tobox.deliveryserviceserver.dto.request.CreateWarehouseRequest;
import com.tobox.deliveryserviceserver.dto.response.WarehouseDto;
import com.tobox.deliveryserviceserver.security.CustomUserDetails;
import com.tobox.deliveryserviceserver.service.WarehouseService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/warehouse")
public class WarehouseController {

    private final WarehouseService warehouseService;

    public WarehouseController(WarehouseService warehouseService) {
        this.warehouseService = warehouseService;
    }

    @PreAuthorize("hasRole('CLIENT')")
    @GetMapping("/list")
    public List<WarehouseDto> getAll() {
        return warehouseService.getAll();
    }

    @PreAuthorize("hasRole('SUPERVISOR')")
    @PostMapping("/create")
    public WarehouseDto create(
            @RequestBody CreateWarehouseRequest createWarehouseRequest,
            @AuthenticationPrincipal CustomUserDetails user) {

        return warehouseService.createWarehouse(createWarehouseRequest, user.getId());
    }
}
