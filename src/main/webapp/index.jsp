<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
    if (userName == null) {
        // If not logged in → redirect to login page
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard - ShopEase</title>
<style>
/* ===== Global Reset ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* ===== Body ===== */
body {
    background: radial-gradient(circle at top, #0f0f0f, #000); /* Sleek black background */
    color: #fff;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

/* ===== Header ===== */
header {
    background: rgba(20, 20, 20, 0.85);
    backdrop-filter: blur(8px);
    color: white;
    padding: 18px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: sticky;
    top: 0;
    z-index: 1000;
    border-bottom: 1px solid rgba(255,255,255,0.1);
}

header h1 {
    font-size: 1.8em;
    letter-spacing: 1px;
    font-weight: 600;
}

header nav a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    padding: 8px 16px;
    border-radius: 25px;
    background: rgba(255, 255, 255, 0.08);
    font-weight: 500;
    transition: all 0.3s ease;
}

header nav a:hover {
    background: rgba(255, 255, 255, 0.2);
}

/* ===== Welcome Message ===== */
.welcome-msg {
    margin: 30px auto 20px;
    padding: 15px 25px;
    background: rgba(255, 255, 255, 0.08);
    border-left: 6px solid #667eea;
    border-radius: 8px;
    color: #f5f5f5;
    font-weight: 500;
    max-width: 700px;
    text-align: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.4);
}

/* ===== Dashboard Cards ===== */
.dashboard-cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
    padding: 20px 40px;
    flex-grow: 1;
}

.card {
    background: rgba(255, 255, 255, 0.07);
    border: 1px solid rgba(255, 255, 255, 0.15);
    border-radius: 15px;
    padding: 25px 20px;
    text-align: center;
    cursor: pointer;
    transition: 0.3s ease;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.4);
}

.card:hover {
    transform: translateY(-6px) scale(1.03);
    background: rgba(255, 255, 255, 0.12);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.6);
}

.card h2 {
    font-size: 1.2em;
    margin-bottom: 10px;
    color: #ffffff;
    font-weight: 600;
}

.card p {
    font-size: 0.85em;
    color: #cccccc;
}

/* ===== Footer ===== */
footer {
    text-align: center;
    padding: 15px;
    background: rgba(255, 255, 255, 0.05);
    color: #aaa;
    font-size: 0.85em;
    border-top: 1px solid rgba(255,255,255,0.1);
    margin-top: auto;
}

footer a {
    color: #667eea;
    text-decoration: none;
    transition: color 0.3s ease;
}

footer a:hover {
    color: #9f7aea;
}
</style>
</head>
<body>

<!-- ===== Header Section ===== -->
<header>
    <h1>ShopEase</h1>
    <nav>
        <a href="<%=request.getContextPath()%>/index.jsp">Home</a>
        <a href="<%= request.getContextPath() %>/products">Products</a>
        <a href="<%=request.getContextPath()%>/cart.jsp">Cart</a>
        <a href="<%=request.getContextPath()%>/logout.jsp">Logout</a>
    </nav>
</header>

<!-- ===== Welcome Message ===== -->
<div class="welcome-msg">
    👋 Welcome back, <strong><%= userName %></strong>! Let's make your shopping amazing today.
</div>

<!-- ===== Dashboard Cards ===== -->
<div class="dashboard-cards">
    <div class="card" onclick="window.location.href='<%=request.getContextPath()%>/products'">
        <h2>🛒 Browse Products</h2>
        <p>Explore our latest products and exciting categories.</p>
    </div>

    <div class="card" onclick="window.location.href='<%=request.getContextPath()%>/cart.jsp'">
        <h2>🧺 Your Cart</h2>
        <p>View and manage items you added to your shopping cart.</p>
    </div>

    <div class="card" onclick="window.location.href='<%=request.getContextPath()%>/orders.jsp'">
        <h2>📦 Order History</h2>
        <p>Track your past purchases and current order statuses.</p>
    </div>

    <div class="card" onclick="window.location.href='<%=request.getContextPath()%>/Profile.jsp'">
        <h2>👤 Profile</h2>
        <p>Update your account details and manage saved addresses.</p>
    </div>
</div>

<!-- ===== Footer Section ===== -->
<footer>
    &copy; 2025 <a href="#">ShopEase</a>. All Rights Reserved.
</footer>

</body>
</html>
