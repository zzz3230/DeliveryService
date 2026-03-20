package com.tobox.deliveryserviceserver.repository;

import com.tobox.deliveryserviceserver.model.Role;
import com.tobox.deliveryserviceserver.model.User;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

@Repository
public class UserRepository {

    private final JdbcTemplate jdbc;

    public UserRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public static User mapUser(ResultSet row) throws SQLException {
        return new User(
                row.getLong("user_id"),
                row.getString("username"),
                row.getString("phone"),
                row.getString("email"),
                Role.parseRole(row.getString("role_id")),
                row.getString("password"),
                row.getTimestamp("created_at")
        );
    }

    public Optional<Long> getUserIdByUsername(String username) {
        try {
            return Optional.of(jdbc.queryForObject(
                    "SELECT user_id FROM users WHERE username = ?",
                    Long.class,
                    username
            ));
        } catch (EmptyResultDataAccessException ex){
            return Optional.empty();
        }
    }

    public User getUserByUsername(String username) {
        return jdbc.queryForObject("SELECT * FROM users WHERE username = ?", (row, n) -> mapUser(row), username);
    }

    public User getUserById(Long id) {
        return jdbc.queryForObject("SELECT * FROM users WHERE user_id = ?", (row, n) -> mapUser(row), id);
    }


//    public void createUser(String name, String email) {
//        jdbc.update(
//                "INSERT INTO users(name, email) VALUES (?, ?)",
//                name, email
//        );
//    }
//
//    public List<User> findAll() {
//        return jdbc.query(
//                "SELECT id, name, email FROM users",
//                (rs, rowNum) -> new User(
//                        rs.getLong("id"),
//                        rs.getString("name"),
//                        rs.getString("email")
//                )
//        );
//    }
}