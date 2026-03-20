package com.tobox.deliveryserviceserver.controller;

import com.tobox.deliveryserviceserver.dto.request.CreateShipmentRequest;
import com.tobox.deliveryserviceserver.dto.response.ShipmentDto;
import com.tobox.deliveryserviceserver.dto.response.ShipmentView;
import com.tobox.deliveryserviceserver.exceptions.ClientException;
import com.tobox.deliveryserviceserver.exceptions.InvalidFieldsValueException;
import com.tobox.deliveryserviceserver.security.CustomUserDetails;
import com.tobox.deliveryserviceserver.service.ShipmentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/shipment")
public class ShipmentController {

    private final ShipmentService shipmentService;

    public ShipmentController(ShipmentService shipmentService) {
        this.shipmentService = shipmentService;
    }


    @Operation(
            security = @SecurityRequirement(name = "bearerAuth")
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200"
            ),
            @ApiResponse(
                    responseCode = "400",
                    content = @Content(schema = @Schema(implementation = InvalidFieldsValueException.Dto.class))
            )
    })
    @PreAuthorize("hasRole('CLIENT')")
    @PostMapping("/create")
    public ShipmentDto create(
            @RequestBody CreateShipmentRequest createShipmentRequest,
            @AuthenticationPrincipal CustomUserDetails user) {
        return shipmentService.createShipment(createShipmentRequest, user.getId());
    }

    @PreAuthorize("hasRole('CLIENT')")
    @GetMapping("/list")
    public List<ShipmentView> list(@AuthenticationPrincipal CustomUserDetails user) {
        return shipmentService.getUserShipments(user.getId());
    }
}
