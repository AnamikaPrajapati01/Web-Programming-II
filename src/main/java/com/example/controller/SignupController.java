package com.example.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.service.UserService;

@Controller
@RequestMapping("/signup")
public class SignupController {

    @Autowired
    private UserService userService;

    @GetMapping
    public String showForm() {
        return "signup";
    }

    @PostMapping
    public String handleSignup(@RequestParam("username") String username,
                               @RequestParam("password") String password,
                               Model model) {

        userService.signup(username, password);
        model.addAttribute("username", username);
        return "UserSummary";
    }
}