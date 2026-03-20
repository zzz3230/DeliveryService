package com.tobox.deliveryserviceserver.security;

import com.tobox.deliveryserviceserver.service.CustomUserDetailsService;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import jakarta.servlet.FilterChain;

import java.io.IOException;
import java.util.List;

@Component
public class JwtFilter extends OncePerRequestFilter {

    private final JwtService jwtService;

    private final CustomUserDetailsService userService;

    public JwtFilter(JwtService jwtService, CustomUserDetailsService userService) {
        this.jwtService = jwtService;
        this.userService = userService;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain chain)
            throws ServletException, IOException {

        String header = request.getHeader("Authorization");

        if (header == null || !header.startsWith("Bearer ")) {
            chain.doFilter(request, response);
            return;
        }

        String token = header.substring(7);

        // Вытаскиваем данные из токена
        String username = jwtService.extractUsername(token);
        Long userId = jwtService.extractUserId(token);
        List<String> roles = jwtService.extractRoles(token);

        // Строим CustomUserDetails напрямую из токена, базы не трогаем
        CustomUserDetails user = new CustomUserDetails(
                userId,
                username,
                "", // пароль не нужен
                roles.stream()
                        .map(SimpleGrantedAuthority::new)
                        .toList()
        );


        UsernamePasswordAuthenticationToken auth =
                new UsernamePasswordAuthenticationToken(
                        user,
                        null,
                        user.getAuthorities()
                );

        SecurityContextHolder.getContext().setAuthentication(auth);

        Authentication auth2 = SecurityContextHolder.getContext().getAuthentication();
        System.out.println(auth2.getAuthorities());

        chain.doFilter(request, response);
    }
}