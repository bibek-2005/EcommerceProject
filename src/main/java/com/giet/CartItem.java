package com.giet;

import java.io.Serializable;

public class CartItem implements Serializable {
    private static final long serialVersionUID = 1L;

    private Product product;
    private int quantity;

    // Default constructor (optional but good for servlet frameworks)
    public CartItem() {}

    // Constructor
    public CartItem(Product product, int quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    // Getters and Setters
    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    // Convenience method: increase quantity
    public void incrementQuantity(int amount) {
        this.quantity += amount;
    }

    // Convenience method: get total price for this item
    public double getTotalPrice() {
        return product.getPrice() * quantity;
    }
}
