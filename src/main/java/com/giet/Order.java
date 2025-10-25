package com.giet;

import java.sql.Timestamp;
import java.util.List;

public class Order {
    private int id;
    private double totalAmount;
    private String paymentMethod;
    private Timestamp orderDate;
    private List<OrderItem> items; // <-- NEW

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

    public Timestamp getOrderDate() { return orderDate; }
    public void setOrderDate(Timestamp orderDate) { this.orderDate = orderDate; }

    public List<OrderItem> getItems() { return items; } // <-- NEW
    public void setItems(List<OrderItem> items) { this.items = items; } // <-- NEW
}
