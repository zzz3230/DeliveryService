package com.tobox.deliveryserviceserver.service;

import com.tobox.deliveryserviceserver.security.CustomUserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.authority.SimpleGrantedAuthority;

import java.util.List;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    // Тут обычно inject Repository
    // @Autowired
    // private UserRepository userRepository;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {

        // Для теста делаем жестко:
        if(username.equals("admin")) {
            return new CustomUserDetails(
                    10L,
                    "admin",
                    "$2a$10$YIKCEVVcG/inga54oRW0YOEYxKmrtmUy3pNichb/aBfYlXCq89ULG", // "1234" bcrypt
                    List.of(new SimpleGrantedAuthority("ROLE_ADMIN"))
            );
        }

        if(username.equals("courier")) {
            return new CustomUserDetails(
                    11L,
                    "courier",
                    "$2a$10$E0.N6L0pIaJ8uYpKX3sRxeAzfY.9vlU/1m5wVkgfnzLx.FVqZyg0i", // "1234" bcrypt
                    List.of(new SimpleGrantedAuthority("ROLE_COURIER"))
            );
        }

        throw new UsernameNotFoundException("User not found: " + username);
    }
}