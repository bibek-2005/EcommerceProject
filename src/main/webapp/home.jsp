<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Home - E-Commerce</title>
    <style>
        /* ===== Reset Styles ===== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f4f4f4;
            color: #333;
            overflow-x: hidden;
        }

        /* ===== Header ===== */
        header {
            background: linear-gradient(90deg, #1e3c72, #2a5298);
            color: white;
            padding: 18px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        header h1 {
            font-size: 28px;
            letter-spacing: 1px;
            font-weight: bold;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin: 0 20px;
            font-size: 16px;
            position: relative;
            transition: color 0.3s ease;
        }

        nav a::after {
            content: "";
            position: absolute;
            width: 0;
            height: 2px;
            left: 0;
            bottom: -5px;
            background-color: #ffd700;
            transition: width 0.3s;
        }

        nav a:hover {
            color: #ffd700;
        }

        nav a:hover::after {
            width: 100%;
        }

        /* ===== Hero Section ===== */
        .hero {
            position: relative;
            height: 90vh;
            background: url('https://images.unsplash.com/photo-1517336714731-489689fd1ca8') center/cover no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }

        .hero::after {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.6);
        }

        .hero-content {
            position: relative;
            z-index: 1;
            max-width: 700px;
            padding: 20px;
            animation: fadeInUp 1.5s ease-in-out;
        }

        .hero-content h2 {
            font-size: 50px;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .hero-content p {
            font-size: 20px;
            margin-bottom: 30px;
            line-height: 1.5;
        }

        .hero-content button {
            padding: 15px 40px;
            font-size: 18px;
            border: none;
            border-radius: 30px;
            background: #ffd700;
            color: #333;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }

        .hero-content button:hover {
            background: #e5c100;
            transform: scale(1.05);
        }

        @keyframes fadeInUp {
            0% { transform: translateY(40px); opacity: 0; }
            100% { transform: translateY(0); opacity: 1; }
        }

        /* ===== Features Section ===== */
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            padding: 60px 40px;
            background: white;
        }

        .feature-card {
            background: #fff;
            padding: 30px 20px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        .feature-card h3 {
            margin-bottom: 15px;
            color: #1e3c72;
            font-size: 22px;
        }

        .feature-card p {
            color: #555;
            font-size: 16px;
        }

        /* ===== Footer ===== */
        footer {
            text-align: center;
            padding: 20px;
            background: #1e3c72;
            color: white;
            font-size: 14px;
            margin-top: 20px;
        }

        footer a {
            color: #ffd700;
            text-decoration: none;
            margin-left: 5px;
        }

        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<header>
    <h1>My E-Commerce Store</h1>
    <nav>
       
        
        <a href="login.jsp">Login</a>
        <a href="Reg.jsp">Register</a>
    </nav>
</header>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">
        <h2>Discover Your Perfect Laptop</h2>
        <p>Shop the latest laptops and accessories with unbeatable deals and premium quality service.</p>
        <button onclick="window.location.href='products'">Shop Now</button>
    </div>
</section>

<!-- Features Section -->
<section class="features">
    <div class="feature-card">
        <h3>💻 Premium Laptops</h3>
        <p>Find top-tier laptops for gaming, business, and everyday use from trusted brands.</p>
    </div>
    <div class="feature-card">
        <h3>🚚 Fast Delivery</h3>
        <p>Get your products delivered to your doorstep with lightning speed and care.</p>
    </div>
    <div class="feature-card">
        <h3>🔒 Secure Checkout</h3>
        <p>Enjoy a safe and secure checkout experience with encrypted payment gateways.</p>
    </div>
    <div class="feature-card">
        <h3>⭐ Customer Support</h3>
        <p>24/7 dedicated support team ready to help you with any queries or issues.</p>
    </div>
</section>

<!-- Footer -->
<footer>
    &copy; 2025 My E-Commerce Store. Built with ❤️ by 
    <a href="#">Your Team</a>.
</footer>
</body>
</html>
