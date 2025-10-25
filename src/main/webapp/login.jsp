<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - ShopEase</title>
<style>
    /* ===== Body Styling ===== */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #000000, #1a1a1a, #2c2c2c); /* Black gradient */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        color: #fff;
    }

    /* ===== Glass Effect Login Container ===== */
    .login-container {
        background: rgba(255, 255, 255, 0.08); /* Transparent container */
        padding: 40px 35px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.6);
        width: 400px;
        backdrop-filter: blur(15px); /* Frosted glass blur */
        text-align: center;
        animation: fadeIn 0.8s ease-in-out;
    }

    /* ===== Heading ===== */
    .login-container h1 {
        margin-bottom: 10px;
        font-size: 2em;
        font-weight: bold;
        color: #fff;
    }

    .login-container p.subtitle {
        font-size: 0.95em;
        color: #ccc;
        margin-bottom: 20px;
    }

    /* ===== Input Fields ===== */
    .login-container input {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: none;
        margin-bottom: 15px;
        background: rgba(255, 255, 255, 0.15);
        color: #fff;
        font-size: 1em;
        transition: all 0.3s ease;
    }

    .login-container input::placeholder {
        color: #bbb;
    }

    .login-container input:focus {
        outline: none;
        background: rgba(255, 255, 255, 0.25);
        box-shadow: 0 0 8px rgba(102, 166, 255, 0.8);
    }

    /* ===== Button Styling ===== */
    .login-container button {
        width: 100%;
        padding: 12px;
        border-radius: 50px;
        border: none;
        background: linear-gradient(to right, #444, #888);
        color: #fff;
        font-size: 1em;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .login-container button:hover {
        background: linear-gradient(to right, #666, #aaa);
        transform: scale(1.05);
    }

    /* ===== Error Message ===== */
    .message {
        color: #ffcc00;
        font-size: 0.9em;
        margin-bottom: 15px;
    }

    /* ===== Register Link ===== */
    .login-container p.register-link {
        margin-top: 15px;
        font-size: 0.9em;
        color: #aaa;
    }

    .login-container a {
        color: #ffd700;
        text-decoration: none;
        font-weight: bold;
    }

    .login-container a:hover {
        text-decoration: underline;
    }

    /* ===== Fade-In Animation ===== */
    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>
</head>
<body>
<div class="login-container">
    <h1>Welcome Back!</h1>
    <p class="subtitle">Log in to continue shopping with ShopEase</p>

    <!-- Display error message if login fails -->
    <c:if test="${not empty errorMessage}">
        <div class="message">${errorMessage}</div>
    </c:if>

    <!-- Login form -->
    <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
        <input type="email" name="email" placeholder="Enter your email" required>
        <input type="password" name="password" placeholder="Enter your password" required>
        <button type="submit">Login</button>
    </form>

    <p class="register-link">
        Don't have an account? 
        <a href="${pageContext.request.contextPath}/Reg.jsp">Register here</a>
    </p>
</div>
</body>
</html>
