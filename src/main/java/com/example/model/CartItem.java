package com.example.model;

import java.math.BigDecimal;

/**
 * CartItem — represents one item stored in the session-based shopping cart.
 */
public class CartItem {

    private Long productId;
    private String name;
    private String imageUrl;
    private BigDecimal price;
    private int quantity;

    public CartItem() {}

    public CartItem(Long productId, String name, String imageUrl, BigDecimal price, int quantity) {
        this.productId = productId;
        this.name      = name;
        this.imageUrl  = imageUrl;
        this.price     = price;
        this.quantity  = quantity;
    }

    public Long   getProductId() { return productId; }
    public void   setProductId(Long productId) { this.productId = productId; }

    public String getName()      { return name; }
    public void   setName(String name) { this.name = name; }

    public String getImageUrl()  { return imageUrl; }
    public void   setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public BigDecimal getPrice() { return price; }
    public void   setPrice(BigDecimal price) { this.price = price; }

    public int    getQuantity()  { return quantity; }
    public void   setQuantity(int quantity) { this.quantity = quantity; }

    /** Convenience: subtotal = price × quantity */
    public BigDecimal getSubtotal() {
        if (price == null) return BigDecimal.ZERO;
        return price.multiply(BigDecimal.valueOf(quantity));
    }
}
