package com.example.service;

import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import jakarta.annotation.PostConstruct;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;

/**
 * UserService — business logic layer for user registration.
 *
 * Responsibilities:
 *  1. Validate business rules (e.g., duplicate email check)
 *  2. Convert between User (Controller model) and UserDTO (DAO/database model)
 *  3. Delegate CRUD operations to UserDAO
 */
@Service
public class UserService {

    private static final Logger logger = LoggerFactory.getLogger(UserService.class);

    private final UserDAO userDAO;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public UserService(UserDAO userDAO) {
        this.userDAO = userDAO;
    }

    /**
     * Initialize default data after the bean is created.
     * Ensures the Gatling test user exists.
     */
    @PostConstruct
    public void init() {
        try {
            // Seed the default ADMIN account
            if (userDAO.findByEmail("admin@shewear.com") == null) {
                String hashedPassword = passwordEncoder.encode("admin123");
                UserDTO adminDto = new UserDTO("Admin", "SheWear", "admin@shewear.com",
                        hashedPassword, "9800000000", "ADMIN");
                userDAO.save(adminDto);
                logger.info("Created default ADMIN account: admin@shewear.com / admin123");
            }
            // Keep the Gatling test user (regular user role)
            if (userDAO.findByEmail("gatling@example.com") == null) {
                registerUser("Gatling", "User", "gatling@example.com", "gatlingpass123", "1234567890");
                logger.info("Created default Gatling test user");
            }
        } catch (Exception e) {
            logger.error("Failed to initialize default users: {}", e.getMessage());
        }
    }


    public User registerUser(String firstName, String lastName, String email, String password, String phone) {
        logger.info("Registering new user: firstName={}, email={}", firstName, email);

        // Business rule: email must be unique
        if (userDAO.findByEmail(email) != null) {
            throw new IllegalArgumentException("An account with this email already exists.");
        }

        // All self-registered users get the USER role by default.
        // Use the seeded admin@shewear.com account for ADMIN access.
        String role = "USER";

        // Hash the password with BCrypt before persisting
        String hashedPassword = passwordEncoder.encode(password);
        UserDTO dto = new UserDTO(firstName, lastName, email, hashedPassword, phone != null ? phone : "", role);
        UserDTO saved = userDAO.save(dto);

        logger.info("User registered successfully with id: {}", saved.getId());
        return toUser(saved);
    }

    /** Retrieve all registered users. */
    public List<User> getAllUsers() {
        List<UserDTO> dtos = userDAO.findAll();
        logger.info("Retrieved {} users from database", dtos.size());
        List<User> users = new ArrayList<>();
        for (UserDTO dto : dtos) {
            users.add(toUser(dto));
        }
        return users;
    }

    /** Find a single user by id. Returns null if not found. */
    public User getUserById(Long id) {
        UserDTO dto = userDAO.findById(id);
        if (dto == null) {
            logger.info("User not found with id: {}", id);
            return null;
        }
        return toUser(dto);
    }

    /** Find a single user by email. Returns null if not found. */
    public User getUserByEmail(String email) {
        UserDTO dto = userDAO.findByEmail(email);
        if (dto == null) {
            logger.info("User not found with email: {}", email);
            return null;
        }
        return toUser(dto);
    }

    /** Update an existing user. Returns null if not found. */
    public User updateUser(Long id, User updated) {
        UserDTO dto = new UserDTO(
            updated.getFirstName(), updated.getLastName(),
            updated.getEmail(), updated.getPassword(),
            updated.getPhone() != null ? updated.getPhone() : "",
            updated.getRole() != null ? updated.getRole() : "USER"
        );
        UserDTO result = userDAO.update(id, dto);
        if (result == null) {
            logger.info("Cannot update - user not found with id: {}", id);
            return null;
        }
        return toUser(result);
    }

    /**
     * Authenticate a user by email and raw password.
     * Uses BCrypt to compare the raw password against the stored hash.
     */
    public boolean authenticate(String email, String rawPassword) {
        UserDTO dto = userDAO.findByEmail(email);
        if (dto == null) {
            logger.warn("Authentication failed - no user found with email: {}", email);
            return false;
        }
        boolean match = passwordEncoder.matches(rawPassword, dto.getPassword());
        if (!match) {
            logger.warn("Authentication failed - wrong password for email: {}", email);
        }
        return match;
    }

    /** Delete a user by id. Returns true if deleted, false if not found. */
    public boolean deleteUser(Long id) {
        boolean deleted = userDAO.delete(id);
        if (!deleted) logger.info("Cannot delete - user not found with id: {}", id);
        return deleted;
    }

    /** Convert UserDTO (database) → User (controller model). */
    private User toUser(UserDTO dto) {
        User u = new User(dto.getFirstName(), dto.getLastName(), dto.getEmail(), dto.getPassword(), dto.getPhone());
        u.setId(dto.getId());
        u.setRole(dto.getRole());
        return u;
    }
}