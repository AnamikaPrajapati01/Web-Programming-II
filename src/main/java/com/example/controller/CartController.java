package com.example.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/cart")
public class CartController {

    // This endpoint is protected in dispatcher-servlet.xml by JwtAuthInterceptor
    // Only requests that include a valid "Authorization: Bearer <token>" will reach here.
    @PostMapping("/add")
    public ResponseEntity<Map<String, Object>> addToCart() {
        
        // At this point, the user is authenticated securely.
        // You would typically extract the user's email from the JWT here 
        // to save the item to THEIR specific database cart record.

        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("message", "Item securely added to cart!");
        
        return ResponseEntity.ok(response);
    }
}
