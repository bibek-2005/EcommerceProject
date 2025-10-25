<%@ page import="java.util.List" %>
<%@ page import="com.giet.CartItem" %>
<%@ page import="com.giet.Product" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    double total = 0.0;
    if(cart != null) {
        for(CartItem item : cart) {
            total += item.getProduct().getPrice() * item.getQuantity();
        }
    }
    session.setAttribute("totalAmount", total); // Save total to session for payment.jsp
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout - ShopEase</title>
<style>
    /* ===== Body & General ===== */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #000000, #1a1a1a, #2c2c2c);
        margin: 0;
        padding: 0;
        color: #fff;
    }

    /* ===== Header ===== */
    header {
        background: linear-gradient(to right, #667eea, #764ba2);
        padding: 20px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
    }

    header h1 {
        font-size: 1.8em;
        margin: 0;
    }

    header nav a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-weight: bold;
        transition: color 0.3s ease;
    }

    header nav a:hover {
        color: #ffd93d;
    }

    /* ===== Checkout Container ===== */
    .checkout-container {
        max-width: 1000px;
        margin: 40px auto;
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(15px);
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.6);
    }

    .checkout-title {
        text-align: center;
        font-size: 2em;
        font-weight: bold;
        margin-bottom: 30px;
        color: #fff;
    }

    /* ===== Checkout Items ===== */
    .checkout-item {
        display: grid;
        grid-template-columns: 100px 1fr 150px;
        align-items: center;
        background: rgba(255, 255, 255, 0.08);
        padding: 15px;
        border-radius: 12px;
        margin-bottom: 15px;
        transition: transform 0.3s ease, background 0.3s ease;
    }

    .checkout-item:hover {
        transform: translateY(-3px);
        background: rgba(255, 255, 255, 0.15);
    }

    .checkout-item img {
        width: 90px;
        height: 90px;
        object-fit: cover;
        border-radius: 10px;
    }

    .checkout-details {
        margin-left: 20px;
    }

    .checkout-details h3 {
        margin: 0 0 8px;
        font-size: 1.2em;
        color: #fff;
    }

    .checkout-details p {
        margin: 4px 0;
        color: #ccc;
        font-size: 0.95em;
    }

    .checkout-subtotal {
        text-align: right;
        font-weight: bold;
        font-size: 1.1em;
        color: #ffd93d;
    }

    /* ===== Total & Confirm ===== */
    .total {
        text-align: right;
        font-size: 1.4em;
        font-weight: bold;
        margin-top: 20px;
        color: #ffd93d;
    }

    .confirm-btn {
        display: block;
        margin: 30px auto 0;
        padding: 12px 40px;
        background: linear-gradient(to right, #ff6b6b, #ff4757);
        color: white;
        border: none;
        border-radius: 50px;
        font-size: 1.1em;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .confirm-btn:hover {
        background: linear-gradient(to right, #ff4757, #ff2e63);
        transform: scale(1.05);
    }

    /* ===== Empty Cart ===== */
    .empty-cart {
        text-align: center;
        padding: 60px 20px;
        color: #ccc;
    }

    .empty-cart a {
        color: #ffd93d;
        font-weight: bold;
        text-decoration: none;
        transition: color 0.3s ease;
    }

    .empty-cart a:hover {
        color: #fff;
    }
</style>
</head>
<body>

<header>
    <h1>ShopEase</h1>
    <nav>
        <a href="index.jsp">Dashboard</a>
        <a href="products">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="logout.jsp">Logout</a>
    </nav>
</header>

<div class="checkout-container">
    <h2 class="checkout-title">Checkout</h2>

    <% if(cart != null && !cart.isEmpty()) { 
        for(CartItem item : cart) { %>
            <div class="checkout-item">
                <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>">
                <div class="checkout-details">
                    <h3><%= item.getProduct().getName() %></h3>
                    <p>Price: ₹<%= String.format("%.2f", item.getProduct().getPrice()) %></p>
                    <p>Quantity: <%= item.getQuantity() %></p>
                </div>
                <div class="checkout-subtotal">
                    ₹<%= String.format("%.2f", item.getProduct().getPrice() * item.getQuantity()) %>
                </div>
            </div>
    <% } %>

    <div class="total">Total Amount: ₹<%= String.format("%.2f", total) %></div>
    <!-- Redirect to payment.jsp -->
    <form action="payment.jsp" method="post">
        <button type="submit" class="confirm-btn">Proceed to Payment</button>
    </form>

    <% } else { %>
        <div class="empty-cart">
            <h2>Your cart is empty!</h2>
            <p><a href="products">Browse Products</a> to add items.</p>
        </div>
    <% } %>
</div>

</body>
</html>
