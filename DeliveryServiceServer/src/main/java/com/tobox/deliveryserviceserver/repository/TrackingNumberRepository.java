package com.tobox.deliveryserviceserver.repository;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

@Repository
public class TrackingNumberRepository {

    private final JdbcTemplate jdbc;

    public TrackingNumberRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public Long generateSequenceNumber() {
        return jdbc.queryForObject("""
            INSERT INTO daily_counters(counter_date, value)
            VALUES (CURRENT_DATE, 1)
            ON CONFLICT (counter_date)
            DO UPDATE SET value = daily_counters.value + 1
            RETURNING value
        """, Long.class);
    }
}
