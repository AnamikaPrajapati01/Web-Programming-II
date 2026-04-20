package com.example.controller;

import com.example.model.User;
import com.example.security.JwtUtil;
import com.example.service.UserService;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;

/**
 * HomeController — handles GET /home.
 *
 * After a successful JS/API login, Login.jsp stores the JWT in localStorage and
 * redirects the browser to /home. This controller tries to resolve the user from:
 *   1. An "Authorization: Bearer <token>" request header, OR
 *   2. A "shewear_token" cookie (optional fallback).
 *
 * If a valid token is found  → shows UserSummary.jsp with user details.
 * If no valid token is found → redirects back to /login.
 */
@Controller
public class HomeController {

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private UserService userService;

    @GetMapping("/home")
    public String home(HttpServletRequest request, Model model) {

        String token = null;

        // 1. Try Authorization header
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            token = authHeader.substring(7);
        }

        // 2. Try cookie fallback (shewear_token)
        if (token == null && request.getCookies() != null) {
            for (Cookie cookie : request.getCookies()) {
                if ("shewear_token".equals(cookie.getName())) {
                    token = cookie.getValue();
                    break;
                }
            }
        }

        // 3. Validate token → extract email → load user
        if (token != null) {
            try {
                Claims claims = jwtUtil.validateToken(token);
                String email = claims.getSubject();
                if (email != null) {
                    User user = userService.getUserByEmail(email);
                    if (user != null) {
                        model.addAttribute("user", user);
                        return "UserSummary";
                    }
                }
            } catch (Exception ignored) {
                // Expired or tampered token — fall through to redirect
            }
        }

        // No valid session → back to login
        return "redirect:/login";
    }
}
