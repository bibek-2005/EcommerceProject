<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Session data
    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
    String userPhone = (String) session.getAttribute("userPhone");

    if (userEmail == null) {
        // Redirect to login if user is not logged in
        response.sendRedirect("login.jsp");
        return;
    }

    // Address list provided by servlet
    List<String[]> addresses = (List<String[]>) request.getAttribute("addresses");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile - ShopEase</title>
    <style>
        /* ===== Global Styles ===== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: radial-gradient(circle at top, #0f0f0f, #000);
            color: #fff;
            min-height: 100vh;
        }

        /* ===== Header ===== */
        header {
            background: rgba(20, 20, 20, 0.85);
            backdrop-filter: blur(8px);
            padding: 18px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        header h1 {
            font-size: 1.6em;
            color: #fff;
        }

        header nav a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
            padding: 8px 14px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.08);
            font-weight: 500;
            transition: all 0.3s ease;
        }

        header nav a:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        /* ===== Container ===== */
        .container {
            max-width: 850px;
            margin: 30px auto;
            background: rgba(255, 255, 255, 0.08);
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.4);
        }

        h2, h3 {
            color: #fff;
            margin-bottom: 15px;
        }

        /* ===== User Info ===== */
        .user-info p {
            margin: 8px 0;
            font-size: 0.95em;
        }

        .user-info input {
            padding: 8px;
            width: 60%;
            margin-left: 10px;
            border: none;
            border-radius: 8px;
            outline: none;
        }

        /* ===== Buttons ===== */
        .remove-btn,
        .update-btn {
            padding: 8px 18px;
            border: none;
            border-radius: 25px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .remove-btn {
            background: #ff6b6b;
        }

        .remove-btn:hover {
            background: #ff4757;
        }

        .update-btn {
            background: #667eea;
        }

        .update-btn:hover {
            background: #5a67d8;
        }

        /* ===== Address List ===== */
        .addresses {
            margin-top: 15px;
        }

        .address-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: rgba(255, 255, 255, 0.05);
            padding: 10px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            margin-bottom: 10px;
            color: #ddd;
        }

        /* ===== Address Form ===== */
        .address-form input {
            width: 18%;
            padding: 8px;
            margin: 3px;
            border: none;
            border-radius: 8px;
            outline: none;
        }

        .address-form button {
            margin-top: 8px;
        }
    </style>
</head>
<body>

<!-- ===== Header ===== -->
<header>
    <h1>My Profile</h1>
    <nav>
        <a href="index.jsp">Dashboard</a>
        <a href="products.jsp">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="logout.jsp">Logout</a>
    </nav>
</header>

<!-- ===== Main Container ===== -->
<div class="container">

    <!-- Update User Info -->
    <h2>User Info</h2>
    <form action="profile" method="post" class="user-info">
        <input type="hidden" name="action" value="update">
        <p>Name: <input type="text" name="name" value="<%= userName %>" required></p>
        <p>Email: <input type="email" value="<%= userEmail %>" disabled></p>
        <p>Phone: <input type="text" name="phone" value="<%= userPhone %>" required></p>
        <p>Password: <input type="password" name="password" placeholder="Enter new password"></p>
        <button type="submit" class="update-btn">Update Details</button>
    </form>

    <!-- Display Saved Addresses -->
    <h2>Saved Addresses</h2>
    <div class="addresses">
        <% if(addresses == null || addresses.isEmpty()){ %>
            <p style="color:#bbb;">No addresses found.</p>
        <% } else {
            for(String[] addr : addresses){ %>
            <div class="address-item">
                <span><%= addr[1] %>, <%= addr[2] %>, <%= addr[3] %>, <%= addr[4] %>, <%= addr[5] %></span>
                <form action="profile" method="post" style="margin:0;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="address_id" value="<%= addr[0] %>">
                    <button class="remove-btn" type="submit">Remove</button>
                </form>
            </div>
        <% }} %>
    </div>

    <!-- Add New Address Form -->
    <h3>Add New Address</h3>
    <form class="address-form" action="profile" method="post">
        <input type="hidden" name="action" value="add">
        <input type="text" name="address_line" placeholder="Address line" required>
        <input type="text" name="city" placeholder="City" required>
        <input type="text" name="state" placeholder="State" required>
        <input type="text" name="postal_code" placeholder="Postal code" required>
        <input type="text" name="country" placeholder="Country" required>
        <button type="submit" class="update-btn">Add</button>
    </form>

</div>

</body>
</html>
