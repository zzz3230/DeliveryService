package com.tobox.deliveryserviceserver.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class User {
    private Long id;
    private String username;
    private String phone;
    private String email;
    private Role role;
    private String password;
    private Timestamp createdAt;
}
