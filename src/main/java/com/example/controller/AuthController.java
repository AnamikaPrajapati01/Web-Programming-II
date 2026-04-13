package com.example.controller;

import com.example.security.JwtUtil;
import com.example.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

/**
 * REST API login endpoint.
 *
 * POST /api/auth/login
 *   Body: { "email": "user@example.com", "password": "secret123" }
 *     OR: { "username": "user@example.com", "password": "secret123" }  ← alias
 *
 *   200 { "status": "success", "token": "<jwt>" }
 *   400 { "status": "error",   "message": "Email and password are required" }
 *   401 { "status": "error",   "message": "Invalid credentials" }
 */
@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private static final Logger logger = LoggerFactory.getLogger(AuthController.class);

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> body) {

        // Accept "email" OR "username" (alias) — both map to the stored email field
        String email = body.get("email") != null ? body.get("email") : body.get("username");
        String password = body.get("password");

        // Validate presence
        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Email and password are required");
            return ResponseEntity.badRequest().body(response);
        }

        if (userService.authenticate(email, password)) {
            String token = jwtUtil.generateToken(email);
            logger.info("API login success for: {}", email);
            Map<String, Object> response = new HashMap<>();
            response.put("status", "success");
            response.put("token", token);
            return ResponseEntity.ok(response);
        }

        logger.warn("API login failed for: {}", email);
        Map<String, Object> response = new HashMap<>();
        response.put("status", "error");
        response.put("message", "Invalid credentials");
        return ResponseEntity.status(401).body(response);
    }
}
