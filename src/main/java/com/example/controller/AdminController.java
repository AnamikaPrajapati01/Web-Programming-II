package com.example.controller;

import com.example.model.Product;
import com.example.model.User;
import com.example.service.ProductService;
import com.example.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

/**
 * AdminController — ADMIN-only dashboard.
 *
 * GET  /admin               → adminPanel.jsp (lists all users + products)
 * POST /admin/users/delete  → delete a user by id
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    @Autowired
    private ProductService productService;

    // ── Dashboard ─────────────────────────────────────────────────────────────
    @GetMapping
    public String dashboard(HttpServletRequest request, Model model) {
        if (!isAdmin(request)) return "redirect:/login";

        User admin = (User) request.getSession(false).getAttribute("loggedInUser");
        List<User>    users    = userService.getAllUsers();
        List<Product> products = productService.getAllProducts();

        model.addAttribute("admin",    admin);
        model.addAttribute("users",    users);
        model.addAttribute("products", products);
        return "adminPanel";  // /WEB-INF/views/adminPanel.jsp
    }

    // ── Delete user ───────────────────────────────────────────────────────────
    @PostMapping("/users/delete")
    public String deleteUser(@RequestParam("id") Long id,
                             HttpServletRequest request) {
        if (!isAdmin(request)) return "redirect:/login";

        // Guard: don't let an admin delete themselves
        User self = (User) request.getSession(false).getAttribute("loggedInUser");
        if (!self.getId().equals(id)) {
            userService.deleteUser(id);
        }
        return "redirect:/admin";
    }

    // ── Helper ────────────────────────────────────────────────────────────────
    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "ADMIN".equals(user.getRole());
    }
}
