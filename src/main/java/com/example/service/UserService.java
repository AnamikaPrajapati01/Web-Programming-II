package com.example.service;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Service;

@Service

public class UserService {

    private Map<String, String> users = new HashMap<>();

    public void signup(String username, String password) {
        users.put(username, password);
    }

    // ADD THIS METHOD
    public boolean usernameExists(String username) {
        return users.containsKey(username);
    }
}