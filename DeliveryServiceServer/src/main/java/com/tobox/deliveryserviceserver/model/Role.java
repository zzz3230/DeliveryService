package com.tobox.deliveryserviceserver.model;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Getter;


@Schema(enumAsRef = true)
@Getter
public enum Role {
    CLIENT("CLIENT"),
    COURIER("COURIER"),
    OPERATOR("OPERATOR"),
    MANAGER("MANAGER"),
    SUPERVISOR("SUPERVISOR"),
    ADMIN("ADMIN");

    private final String roleId;
    Role(String roleId) {
        this.roleId = roleId;
    }

    public static Role parseRole(String roleId) {
        for (Role role : Role.values()) {
            if(role.roleId.equals(roleId))
                return role;
        }
        return null;
    }
}
