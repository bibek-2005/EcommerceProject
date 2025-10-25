<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - ShopEase</title>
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

    /* ===== Transparent Glass Effect Container ===== */
    .register-container {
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
    .register-container h1 {
        margin-bottom: 10px;
        font-size: 2em;
        font-weight: bold;
        color: #fff;
    }

    .register-container p.welcome-text {
        font-size: 1em;
        margin-bottom: 20px;
        color: #ccc;
    }

    /* ===== Input Fields ===== */
    .register-container input {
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

    .register-container input::placeholder {
        color: #bbb;
    }

    .register-container input:focus {
        outline: none;
        background: rgba(255, 255, 255, 0.25);
        box-shadow: 0 0 8px rgba(102, 166, 255, 0.8);
    }

    /* ===== Button Styling ===== */
    .register-container button {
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

    .register-container button:hover {
        background: linear-gradient(to right, #666, #aaa);
        transform: scale(1.05);
    }

    /* ===== Login Link ===== */
    .register-container p.login-link {
        margin-top: 15px;
        font-size: 0.9em;
        color: #aaa;
    }

    .register-container a {
        color: #ffd700;
        text-decoration: none;
        font-weight: bold;
    }

    .register-container a:hover {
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
<div class="register-container">
    <h1>Welcome, New User! 👋</h1>
    <p class="welcome-text">Create your ShopEase account and start shopping today.</p>

    <form action="RegisterServlet" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="phone" placeholder="Phone" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Register</button>
    </form>

    <p class="login-link">
        Already have an account? <a href="login.jsp">Login here</a>
    </p>
</div>
</body>
</html>
