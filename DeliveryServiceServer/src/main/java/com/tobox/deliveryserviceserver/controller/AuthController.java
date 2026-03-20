package com.tobox.deliveryserviceserver.controller;

import com.tobox.deliveryserviceserver.dto.request.LoginRequest;
import com.tobox.deliveryserviceserver.security.CustomUserDetails;
import com.tobox.deliveryserviceserver.security.JwtService;
import com.tobox.deliveryserviceserver.service.CustomUserDetailsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/auth")
public class AuthController {

    private final AuthenticationManager authManager;
    private final JwtService jwtService;

    public AuthController(AuthenticationManager authManager, JwtService jwtService) {
        this.authManager = authManager;
        this.jwtService = jwtService;
    }

    @PostMapping({"/login", "/login/"})
    public String login(@RequestBody LoginRequest request) {
        System.out.println(request);

        // Проверка username/password
        Authentication auth = authManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        request.getUsername(),
                        request.getPassword()
                )
        );

        // UserDetails из CustomUserDetailsService
        CustomUserDetails user = (CustomUserDetails) auth.getPrincipal();

        // Генерация JWT
        return jwtService.generateToken(user);
    }
}