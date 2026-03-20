package com.tobox.deliveryserviceserver.dto.response;

import com.tobox.deliveryserviceserver.model.Role;
import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class PersonalUserDto {
    private Long id;
    private String username;
    private Role role;
    private String personalCode;
}
