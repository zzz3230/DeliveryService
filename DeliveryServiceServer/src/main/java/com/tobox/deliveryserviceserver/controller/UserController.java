package com.tobox.deliveryserviceserver.controller;

import com.tobox.deliveryserviceserver.dto.response.PersonalUserDto;
import com.tobox.deliveryserviceserver.dto.response.UserDto;
import com.tobox.deliveryserviceserver.exceptions.ClientException;
import com.tobox.deliveryserviceserver.model.User;
import com.tobox.deliveryserviceserver.repository.UserRepository;
import com.tobox.deliveryserviceserver.security.CustomUserDetails;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/user")
public class UserController {

    UserRepository userRepository;

    public UserController(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @GetMapping("get_info")
    public User getUser() {
        return null;
    }

    @Operation(
            security = @SecurityRequirement(name = "bearerAuth")
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Успех"
            ),
            @ApiResponse(
                    responseCode = "401",
                    description = "Unauthorized",
                    content = @Content(schema = @Schema(implementation = ClientException.Dto.class))
            ),
            @ApiResponse(
                    responseCode = "403",
                    description = "Forbidden",
                    content = @Content(schema = @Schema(implementation = ClientException.Dto.class))
            )
    })
    @PreAuthorize("hasRole('CLIENT')")
    @GetMapping("me")
    public PersonalUserDto me(@AuthenticationPrincipal CustomUserDetails user) {
        User userData = userRepository.getUserById(user.getId());
        return new PersonalUserDto(
                userData.getId(),
                userData.getUsername(),
                userData.getRole(),
                "USER-" + userData.getId()
        );
    }
}
