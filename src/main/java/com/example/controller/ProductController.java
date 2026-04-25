package com.example.controller;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.model.Product;
import com.example.model.User;
import com.example.service.ProductService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/products")
public class ProductController {

    @Autowired
    private ProductService productService;

    @GetMapping
    public String viewProducts(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login"; // Must be logged in to view products
        }

        User user = (User) session.getAttribute("loggedInUser");
        model.addAttribute("user", user);

        List<Product> products = productService.getAllProducts();
        model.addAttribute("products", products);

        return "productSummary"; // Will dispatch to /WEB-INF/views/productSummary.jsp
    }

    @PostMapping("/add")
    public String addProduct(
            @RequestParam("name") String name,
            @RequestParam("description") String description,
            @RequestParam("price") BigDecimal price,
            @RequestParam("imageUrl") String imageUrl,
            HttpServletRequest request,
            Model model) {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        if (!"ADMIN".equals(user.getRole())) {
            // Not authorized
            return "redirect:/products";
        }

        try {
            productService.addProduct(name, description, price, imageUrl);
        } catch (Exception e) {
            model.addAttribute("errorMessage", "Failed to add product: " + e.getMessage());
        }

        return "redirect:/products";
    }

    @PostMapping("/delete")
    public String deleteProduct(@RequestParam("id") Long id, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        if ("ADMIN".equals(user.getRole())) {
            productService.deleteProduct(id);
        }

        return "redirect:/products";
    }
}
