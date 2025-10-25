<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Successful - ShopEase</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #000, #1a1a1a);
    color: #fff;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    text-align: center;
}
.success-box {
    background: rgba(255,255,255,0.05);
    padding: 40px 30px;
    border-radius: 20px;
    backdrop-filter: blur(10px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.6);
}
.success-box h1 { color: #ffd93d; }
.success-box a { color: #ff6b6b; text-decoration: none; font-weight: bold; }
.success-box a:hover { text-decoration: underline; }
</style>
</head>
<body>
<div class="success-box">
    <h1>🎉 Your order has been placed successfully!</h1>
    <p>Thank you for shopping with ShopEase.</p>
    <p><a href="index.jsp">Go back to Dashboard</a></p>
</div>
</body>
</html>
