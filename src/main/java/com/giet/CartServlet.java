package com.giet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart/add")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/ecommerce";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Bibek2006@@@";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get product ID from request
        int productId = Integer.parseInt(request.getParameter("productId"));

        // 2. Get logged-in user ID from session
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            // If user is not logged in
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // 3. Fetch product details
            String sql = "SELECT * FROM products WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Product product = new Product();
                product.setId(rs.getInt("id"));
                product.setName(rs.getString("name"));
                product.setDescription(rs.getString("description"));
                product.setPrice(rs.getDouble("price"));
                product.setImageUrl(rs.getString("image_url"));
                product.setCategory(rs.getString("category"));

                // 4. Session-based cart handling
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                if (cart == null) cart = new ArrayList<>();

                boolean found = false;
                for (CartItem item : cart) {
                    if (item.getProduct().getId() == product.getId()) {
                        item.setQuantity(item.getQuantity() + 1);
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    cart.add(new CartItem(product, 1));
                }

                session.setAttribute("cart", cart);

                // 5. Database persistence - insert or update
                String insertSql = "INSERT INTO cart (user_id, product_id, quantity) " +
                                   "VALUES (?, ?, 1) " +
                                   "ON DUPLICATE KEY UPDATE quantity = quantity + 1";
                PreparedStatement ps2 = conn.prepareStatement(insertSql);
                ps2.setInt(1, userId);
                ps2.setInt(2, productId);
                ps2.executeUpdate();
                ps2.close();
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 6. Redirect back to products page
        response.sendRedirect(request.getContextPath() + "/products");
    }
}
