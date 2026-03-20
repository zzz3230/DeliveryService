package com.tobox.deliveryserviceserver.service;

import com.tobox.deliveryserviceserver.dto.request.CreateShipmentRequest;
import com.tobox.deliveryserviceserver.dto.response.ShipmentDto;
import com.tobox.deliveryserviceserver.dto.response.ShipmentView;
import com.tobox.deliveryserviceserver.exceptions.InvalidFieldsValueException;
import com.tobox.deliveryserviceserver.mapper.ShipmentMapper;
import com.tobox.deliveryserviceserver.model.CargoType;
import com.tobox.deliveryserviceserver.model.Shipment;
import com.tobox.deliveryserviceserver.model.Status;
import com.tobox.deliveryserviceserver.repository.ShipmentRepository;
import com.tobox.deliveryserviceserver.repository.UserRepository;
import com.tobox.deliveryserviceserver.repository.WarehouseRepository;
import com.tobox.deliveryserviceserver.service.utility.TrackingNumberGenerator;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class ShipmentService {

    TrackingNumberGenerator trackingNumberGenerator;
    UserRepository userRepository;
    ShipmentRepository shipmentRepository;
    WarehouseRepository warehouseRepository;


    public ShipmentService(
            TrackingNumberGenerator trackingNumberGenerator,
            UserRepository userRepository,
            ShipmentRepository shipmentRepository,
            WarehouseRepository warehouseRepository) {
        this.trackingNumberGenerator = trackingNumberGenerator;
        this.userRepository = userRepository;
        this.shipmentRepository = shipmentRepository;
        this.warehouseRepository = warehouseRepository;
    }

    @Transactional
    public ShipmentDto createShipment(CreateShipmentRequest request, Long createdByUserId) {

        List<InvalidFieldsValueException.Entry> errors = new ArrayList<>();
        Optional<Long> recipientId = userRepository.getUserIdByUsername(request.getRecipientUsername());
        if(recipientId.isEmpty()){
            errors.add(new InvalidFieldsValueException.Entry(
                    "recipientUsername",
                    "USER_NOT_FOUND",
                    "Username not found"
            ));
        }

        if(!warehouseRepository.existsById(request.getWarehouseId())){
            errors.add(new InvalidFieldsValueException.Entry(
                    "warehouseId",
                    "WAREHOUSE_NOT_FOUND",
                    "Warehouse not found"
            ));
        }

        if(!errors.isEmpty()){
            throw new InvalidFieldsValueException(errors);
        }

        String trackingNumber = trackingNumberGenerator.generate();

        Shipment shipment = new Shipment();
        shipment.setSenderId(createdByUserId);
        shipment.setWarehouseId(request.getWarehouseId());

        shipment.setRecipientId(recipientId.get());

        shipment.setCurrentStatus(Status.WAITING_PICKUP);
        shipment.setTrackingNumber(trackingNumber);
        shipment.setCargoType(CargoType.DEFAULT);

        Long id = shipmentRepository.createShipment(shipment);

        shipment.setId(id);

        return ShipmentMapper.toDto(shipment);
    }

    public List<ShipmentView> getUserShipments(Long userId) {
        return shipmentRepository.getViewByParticipantId(userId);
    }
}
