package com.tobox.deliveryserviceserver.service.utility;

import com.tobox.deliveryserviceserver.repository.TrackingNumberRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Date;

@Service
public class TrackingNumberGenerator {

    private TrackingNumberRepository trackingNumberRepository;

    public TrackingNumberGenerator(TrackingNumberRepository trackingNumberRepository) {
        this.trackingNumberRepository = trackingNumberRepository;
    }


    public String generate() {

        Long number = trackingNumberRepository.generateSequenceNumber();

        return "SHIP-" + LocalDate.now().format(DateTimeFormatter.BASIC_ISO_DATE)
                + "-" + String.format("%03d", number);
    }
}
