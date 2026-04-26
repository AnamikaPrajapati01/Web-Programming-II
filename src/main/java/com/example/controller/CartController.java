package com.example.controller;

import com.example.model.CartItem;
import com.example.model.Product;
import com.example.model.User;
import com.example.service.ProductService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

/**
 * CartController — handles session-based shopping cart.
 *
 *  POST /cart/add?productId=X    → add item to cart, redirect back to /products
 *  GET  /cart                    → view cart summary
 *  POST /cart/remove?productId=X → remove item from cart
 *  POST /cart/clear              → empty the entire cart
 */
@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private ProductService productService;

    // ── Session key used for the cart list ──
    private static final String CART_KEY = "shewear_cart";

    // ── Add to cart ──────────────────────────────────────────────────────────
    @PostMapping("/add")
    public String addToCart(@RequestParam("productId") Long productId,
                            HttpServletRequest request) {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        Product product = productService.getProductById(productId);
        if (product == null) {
            return "redirect:/home";
        }

        List<CartItem> cart = getCart(session);

        // If the product is already in the cart, increment the quantity
        boolean found = false;
        for (CartItem item : cart) {
            if (item.getProductId().equals(productId)) {
                item.setQuantity(item.getQuantity() + 1);
                found = true;
                break;
            }
        }

        if (!found) {
            cart.add(new CartItem(product.getId(), product.getName(),
                    product.getImageUrl(), product.getPrice(), 1));
        }

        session.setAttribute(CART_KEY, cart);
        return "redirect:/home";
    }

    // ── View cart ────────────────────────────────────────────────────────────
    @GetMapping
    public String viewCart(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        List<CartItem> cart = getCart(session);

        BigDecimal total = cart.stream()
                .map(CartItem::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        model.addAttribute("user", user);
        model.addAttribute("cartItems", cart);
        model.addAttribute("cartTotal", total);
        return "cart";   // /WEB-INF/views/cart.jsp
    }

    // ── Remove one item ───────────────────────────────────────────────────────
    @PostMapping("/remove")
    public String removeFromCart(@RequestParam("productId") Long productId,
                                  HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        List<CartItem> cart = getCart(session);
        cart.removeIf(item -> item.getProductId().equals(productId));
        session.setAttribute(CART_KEY, cart);
        return "redirect:/cart";
    }

    // ── Clear entire cart ─────────────────────────────────────────────────────
    @PostMapping("/clear")
    public String clearCart(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.removeAttribute(CART_KEY);
        }
        return "redirect:/cart";
    }

    // ── Helper ────────────────────────────────────────────────────────────────
    @SuppressWarnings("unchecked")
    private List<CartItem> getCart(HttpSession session) {
        Object obj = session.getAttribute(CART_KEY);
        if (obj instanceof List) {
            return (List<CartItem>) obj;
        }
        List<CartItem> newCart = new ArrayList<>();
        session.setAttribute(CART_KEY, newCart);
        return newCart;
    }
}
