<%@ page import="java.util.List" %>
<%@ page import="com.giet.CartItem" %>
<%@ page import="com.giet.Product" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    double total = 0.0;
    if(cart != null) {
        for(CartItem item : cart) {
            total += item.getProduct().getPrice() * item.getQuantity();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart - ShopEase</title>
    <style>
        /* ==== Body with Gradient Background ==== */
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            margin: 0;
            padding: 0;
            min-height: 100vh;
        }

        /* ==== Header ==== */
        header {
            background: rgba(0, 0, 0, 0.6) !important;
            color: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(10px);
        }

        header a {
            color: white !important;
            text-decoration: none;
            margin-left: 15px;
            font-weight: bold;
            transition: color 0.3s ease;
        }

        header a:hover {
            color: #ffd700 !important;
        }

        /* ==== Transparent Cart Container ==== */
        .cart-container {
            max-width: 1000px;
            margin: 30px auto;
            background: rgba(255, 255, 255, 0.2) !important; /* transparent glass effect */
            backdrop-filter: blur(15px) !important;
            padding: 20px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            color: white;
        }

        /* ==== Cart Item ==== */
        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.3);
            transition: all 0.3s ease;
        }

        /* Smaller Product Image */
        .cart-item img {
            width: 70px !important;
            height: 70px !important;
            object-fit: cover !important;
            border-radius: 8px !important;
            border: 2px solid rgba(255, 255, 255, 0.5);
        }

        /* Product Text */
        .cart-item h3 {
            margin: 0;
            color: white !important;
            font-size: 16px;
        }

        .cart-item p {
            margin: 5px 0;
            color: #e0e0e0 !important;
            font-size: 14px;
        }

        /* ==== Quantity Controls ==== */
        .qty-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .qty-controls button {
            width: 30px;
            height: 30px;
            border: none;
            border-radius: 50%;
            background: #667eea !important;
            color: white !important;
            font-size: 18px;
            cursor: pointer;
            transition: transform 0.3s ease;
        }

        .qty-controls button:hover {
            background: #5a67d8 !important;
            transform: scale(1.1);
        }

        .qty-value {
            min-width: 25px;
            text-align: center;
            font-weight: bold;
            font-size: 16px;
            color: white;
        }

        /* ==== Remove Button ==== */
        .remove-btn {
            padding: 8px 15px;
            border: none;
            border-radius: 50px;
            background: rgba(255, 99, 99, 0.8) !important;
            color: white !important;
            cursor: pointer;
            font-size: 14px;
            transition: background 0.3s ease;
        }

        .remove-btn:hover {
            background: rgba(255, 71, 71, 1) !important;
        }

        /* ==== Total and Checkout ==== */
        .total {
            text-align: right;
            font-weight: bold;
            font-size: 1.2em;
            margin-top: 20px;
            color: #fff !important;
        }

        .checkout-btn {
            float: right;
            margin-top: 20px;
            padding: 12px 30px;
            background: rgba(102, 126, 234, 0.9) !important;
            color: white !important;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-size: 16px;
            transition: background 0.3s ease, transform 0.3s ease;
        }

        .checkout-btn:hover {
            background: rgba(90, 103, 216, 1) !important;
            transform: scale(1.05);
        }

        /* ==== Empty Cart ==== */
        .empty-cart {
            text-align: center;
            padding: 50px;
            color: white;
        }

        /* Animation Effect */
        .fade {
            opacity: 0.5;
            transform: scale(0.95);
        }
    </style>
</head>
<body>

<header>
    <h1>ShopEase Cart</h1>
    <nav>
        <a href="index.jsp">Dashboard</a>
        <a href="products">Products</a>
        <a href="cart" class="active">Cart</a>
        <a href="logout.jsp">Logout</a>
    </nav>
</header>

<div class="cart-container">
    <% if(cart != null && !cart.isEmpty()) { 
        for(CartItem item : cart) { %>
            <div class="cart-item" id="item-<%=item.getProduct().getId()%>">
                <!-- Product Image -->
                <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>">

                <!-- Product Details -->
                <div>
                    <h3><%= item.getProduct().getName() %></h3>
                    <p>Price: ₹<%= String.format("%.2f", item.getProduct().getPrice()) %></p>
                    <p>Category: <%= item.getProduct().getCategory() %></p>
                </div>

                <!-- Quantity Controls -->
                <div class="qty-controls">
                    <button onclick="updateQuantity(<%=item.getProduct().getId()%>, 'decrease')">-</button>
                    <span class="qty-value" id="qty-<%=item.getProduct().getId()%>"><%= item.getQuantity() %></span>
                    <button onclick="updateQuantity(<%=item.getProduct().getId()%>, 'increase')">+</button>
                </div>

                <!-- Remove Button -->
                <button class="remove-btn" onclick="removeItem(<%=item.getProduct().getId()%>)">Remove</button>
            </div>
    <% } %>
        <div class="total" id="cart-total">
            Total: ₹<%= String.format("%.2f", total) %>
        </div>
        <button class="checkout-btn" onclick="window.location.href='checkout.jsp'">
            Proceed to Checkout
        </button>
    <% } else { %>
        <div class="empty-cart">
            <h2>Your cart is empty!</h2>
            <p><a href="products" style="color: #ffd700;">Browse Products</a> to add items.</p>
        </div>
    <% } %>
</div>

<script>
    // Update Quantity Dynamically
    function updateQuantity(productId, action) {
        const qtyElement = document.getElementById("qty-" + productId);
        const itemElement = document.getElementById("item-" + productId);

        itemElement.classList.add('fade');

        fetch("<%=request.getContextPath()%>/cart/update", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: "productId=" + productId + "&action=" + action
        })
        .then(response => response.json())
        .then(data => {
            itemElement.classList.remove('fade');
            if (data.success) {
                if (data.newQuantity > 0) {
                    qtyElement.textContent = data.newQuantity;
                } else {
                    itemElement.style.display = "none";
                }
                document.getElementById("cart-total").textContent =
                    "Total: ₹" + data.newTotal.toFixed(2);

                if (data.newTotal === 0) {
                    document.querySelector(".cart-container").innerHTML =
                        '<div class="empty-cart"><h2>Your cart is empty!</h2>' +
                        '<p><a href="products" style="color: #ffd700;">Browse Products</a> to add items.</p></div>';
                }
            } else {
                alert(data.message || "Failed to update cart");
            }
        })
        .catch(err => {
            itemElement.classList.remove('fade');
            alert("Error updating quantity");
            console.error(err);
        });
    }

    // Remove Item
    function removeItem(productId) {
        if (!confirm("Are you sure you want to remove this item?")) return;

        fetch("<%=request.getContextPath()%>/cart/remove", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: "productId=" + productId
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                document.getElementById("item-" + productId).style.display = "none";
                document.getElementById("cart-total").textContent =
                    "Total: ₹" + data.newTotal.toFixed(2);

                if (data.newTotal === 0) {
                    document.querySelector(".cart-container").innerHTML =
                        '<div class="empty-cart"><h2>Your cart is empty!</h2>' +
                        '<p><a href="products" style="color: #ffd700;">Browse Products</a> to add items.</p></div>';
                }
            } else {
                alert(data.message || "Failed to remove item");
            }
        })
        .catch(err => {
            alert("Error removing item");
            console.error(err);
        });
    }
</script>

</body>
</html>
