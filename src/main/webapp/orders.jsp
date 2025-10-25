<%@ page import="java.util.List" %>
<%@ page import="com.giet.Order" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order History - ShopEase</title>
    <style>
        body {
            background: #000;
            color: #fff;
            font-family: Arial, sans-serif;
            padding: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: rgba(255,255,255,0.05);
        }
        th, td {
            padding: 12px;
            border: 1px solid rgba(255,255,255,0.2);
            text-align: center;
        }
        th {
            background: rgba(255,255,255,0.15);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .no-orders {
            text-align: center;
            margin-top: 50px;
            font-size: 1.2em;
            color: #ccc;
        }
        a { color: #ffd93d; }
    </style>
</head>
<body>
<h2>Your Order History</h2>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    if (orders != null && !orders.isEmpty()) {
%>
<table>
    <thead>
        <tr>
            <th>Order ID</th>
            <th>Total Amount</th>
            <th>Payment Method</th>
            <th>Order Date</th>
        </tr>
    </thead>
    <tbody>
        <% for (Order order : orders) { %>
            <tr>
                <td><%= order.getId() %></td>
                <td>₹<%= order.getTotalAmount() %></td>
                <td><%= order.getPaymentMethod() %></td>
                <td><%= order.getOrderDate() %></td>
            </tr>
        <% } %>
    </tbody>
</table>
<%
    } else {
%>
<div class="no-orders">
    You haven't placed any orders yet. <a href="products">Start Shopping</a>
</div>
<%
    }
%>
</body>
</html>
