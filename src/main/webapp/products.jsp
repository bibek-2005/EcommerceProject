<%@ page import="java.util.List" %>
<%@ page import="com.giet.Product" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products - ShopEase</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
    background: #000; /* Black background */
    color: #fff;
    min-height: 100vh;
    font-size: 14px;
}

/* HEADER */
header {
    background: rgba(102, 126, 234, 0.2);
    backdrop-filter: blur(10px);
    padding: 15px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: #fff;
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 4px 15px rgba(255,255,255,0.1);
}

header h1 {
    font-size: 1.5em;
    font-weight: bold;
    letter-spacing: 1px;
}

header nav a {
    color: #fff;
    text-decoration: none;
    margin-left: 20px;
    padding: 6px 14px;
    border-radius: 20px;
    transition: 0.3s ease-in-out;
    font-weight: 500;
    background: rgba(255, 255, 255, 0.1);
    font-size: 0.9em;
}

header nav a.active,
header nav a:hover {
    background: rgba(255, 255, 255, 0.25);
    backdrop-filter: blur(6px);
}

/* SEARCH BAR */
.search-container {
    max-width: 600px;
    margin: 20px auto;
    display: flex;
    justify-content: center;
    align-items: center;
}

.search-container input[type="text"] {
    width: 65%;
    padding: 8px 15px;
    border: 2px solid rgba(102, 126, 234, 0.6);
    border-right: none;
    border-radius: 50px 0 0 50px;
    font-size: 0.9em;
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(6px);
    color: #fff;
}

.search-container input[type="text"]::placeholder {
    color: #ccc;
}

.search-container button {
    padding: 8px 18px;
    background: rgba(102, 126, 234, 0.7);
    color: white;
    border: none;
    border-radius: 0 50px 50px 0;
    cursor: pointer;
    font-size: 0.9em;
    backdrop-filter: blur(6px);
}

/* PRODUCTS */
.products-container {
    padding: 20px 30px;
}

.products-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
    gap: 20px;
    justify-content: center;
}

.product-card {
    background: rgba(255, 255, 255, 0.08);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 15px;
    padding: 12px;
    text-align: center;
    backdrop-filter: blur(8px);
    box-shadow: 0 4px 15px rgba(255, 255, 255, 0.05);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.product-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 18px rgba(255,255,255,0.1);
}

.product-card img {
    max-width: 100%;
    height: 120px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 8px;
}

.product-card h2 {
    font-size: 1em;
    margin-bottom: 5px;
    color: #fff;
}

.product-card p {
    font-size: 0.8em;
    color: #ccc;
    min-height: 35px;
    margin-bottom: 6px;
}

.product-card .price {
    font-size: 1em;
    font-weight: bold;
    color: #ff6b6b;
    margin: 8px 0;
}

.product-card .category {
    font-size: 0.75em;
    color: #aaa;
    margin-bottom: 8px;
}

/* BUTTONS */
.product-card button {
    padding: 6px 12px;
    margin: 3px;
    border: none;
    border-radius: 30px;
    font-size: 0.75em;
    cursor: pointer;
    backdrop-filter: blur(6px);
    transition: background 0.3s ease;
}

.add-cart-btn {
    background: rgba(102, 126, 234, 0.6);
    color: white;
}

.add-cart-btn:hover {
    background: rgba(102, 126, 234, 0.9);
}

.buy-now-btn {
    background: rgba(255, 107, 107, 0.6);
    color: white;
}

.buy-now-btn:hover {
    background: rgba(255, 107, 107, 0.9);
}

.no-products {
    text-align: center;
    font-size: 1.2em;
    color: #bbb;
    padding: 40px;
}

@media screen and (max-width: 768px) {
    .search-container input[type="text"] {
        width: 55%;
    }

    .products-container {
        padding: 15px;
    }

    .product-card img {
        height: 100px;
    }
}
</style>
</head>
<body>

<header>
    <h1>ShopEase</h1>
    <nav>
        <a href="index.jsp">Dashboard</a>
        <a href="products" class="active">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="logout.jsp">Logout</a>
    </nav>
</header>

<!-- SEARCH BAR -->
<div class="search-container">
    <form action="products" method="get">
        <input type="text" name="query" placeholder="Search for products..." />
        <button type="submit">Search</button>
    </form>
</div>

<!-- ALL PRODUCTS SECTION -->
<div class="products-container">
    <% if (products != null && !products.isEmpty()) { %>
        <div class="products-grid">
            <% for (Product p : products) { %>
                <div class="product-card">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                    <h2><%= p.getName() %></h2>
                    <p><%= p.getDescription() %></p>
                    <div class="price">&#8377;<%= String.format("%.2f", p.getPrice()) %></div>
                    <div class="category">Category: <%= p.getCategory() %></div>
                    <button class="add-cart-btn" onclick="window.location.href='cart/add?productId=<%=p.getId()%>'">
                        Add to Cart
                    </button>
                    <button class="buy-now-btn" onclick="window.location.href='checkout.jsp?productId=<%=p.getId()%>'">
                        Buy Now
                    </button>
                </div>
            <% } %>
        </div>
    <% } else { %>
        <div class="no-products">🚫 No products available right now. Check back later!</div>
    <% } %>
</div>

<!-- BRAND SPECIFIC SECTIONS -->
<div class="products-container">

    <%-- Lenovo Section --%>
    <h2 style="color:#fff; margin-bottom:10px;">Lenovo Laptops</h2>
    <div class="products-grid">
        <% for (Product p : products) {
            if (p.getName().toLowerCase().contains("lenovo")) { %>
                <div class="product-card">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                    <h2><%= p.getName() %></h2>
                    <p><%= p.getDescription() %></p>
                    <div class="price">&#8377;<%= String.format("%.2f", p.getPrice()) %></div>
                    <div class="category">Category: <%= p.getCategory() %></div>
                    <button class="add-cart-btn" onclick="window.location.href='cart/add?productId=<%=p.getId()%>'">
                        Add to Cart
                    </button>
                    <button class="buy-now-btn" onclick="window.location.href='checkout.jsp?productId=<%=p.getId()%>'">
                        Buy Now
                    </button>
                </div>
        <%  }
        } %>
    </div>

    <%-- HP Section --%>
    <h2 style="color:#fff; margin-bottom:10px;">HP Laptops</h2>
    <div class="products-grid">
        <% for (Product p : products) {
            if (p.getName().toLowerCase().contains("hp")) { %>
                <div class="product-card">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                    <h2><%= p.getName() %></h2>
                    <p><%= p.getDescription() %></p>
                    <div class="price">&#8377;<%= String.format("%.2f", p.getPrice()) %></div>
                    <div class="category">Category: <%= p.getCategory() %></div>
                    <button class="add-cart-btn" onclick="window.location.href='cart/add?productId=<%=p.getId()%>'">
                        Add to Cart
                    </button>
                    <button class="buy-now-btn" onclick="window.location.href='checkout.jsp?productId=<%=p.getId()%>'">
                        Buy Now
                    </button>
                </div>
        <%  }
        } %>
    </div>

    <%-- Mac Section --%>
    <h2 style="color:#fff; margin-bottom:10px;">Apple MacBooks</h2>
    <div class="products-grid">
        <% for (Product p : products) {
            if (p.getName().toLowerCase().contains("mac") || p.getName().toLowerCase().contains("apple")) { %>
                <div class="product-card">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                    <h2><%= p.getName() %></h2>
                    <p><%= p.getDescription() %></p>
                    <div class="price">&#8377;<%= String.format("%.2f", p.getPrice()) %></div>
                    <div class="category">Category: <%= p.getCategory() %></div>
                    <button class="add-cart-btn" onclick="window.location.href='cart/add?productId=<%=p.getId()%>'">
                        Add to Cart
                    </button>
                    <button class="buy-now-btn" onclick="window.location.href='checkout.jsp?productId=<%=p.getId()%>'">
                        Buy Now
                    </button>
                </div>
        <%  }
        } %>
    </div>

    <%-- Asus Section --%>
    <h2 style="color:#fff; margin-bottom:10px;">Asus Laptops</h2>
    <div class="products-grid">
        <% for (Product p : products) {
            if (p.getName().toLowerCase().contains("asus")) { %>
                <div class="product-card">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                    <h2><%= p.getName() %></h2>
                    <p><%= p.getDescription() %></p>
                    <div class="price">&#8377;<%= String.format("%.2f", p.getPrice()) %></div>
                    <div class="category">Category: <%= p.getCategory() %></div>
                    <button class="add-cart-btn" onclick="window.location.href='cart/add?productId=<%=p.getId()%>'">
                        Add to Cart
                    </button>
                    <button class="buy-now-btn" onclick="window.location.href='checkout.jsp?productId=<%=p.getId()%>'">
                        Buy Now
                    </button>
                </div>
        <%  }
        } %>
    </div>

</div>

</body>
</html>
