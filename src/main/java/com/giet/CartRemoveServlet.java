package com.giet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.json.JSONObject;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;

@WebServlet("/cart/remove")
public class CartRemoveServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/ecommerce";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Bibek2006@@@";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        JSONObject json = new JSONObject();

        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            HttpSession session = request.getSession();
            Integer userId = (Integer) session.getAttribute("userId");

            if (userId == null) {
                json.put("success", false);
                json.put("message", "User not logged in");
                out.print(json);
                return;
            }

            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            double newTotal = 0.0;

            if (cart != null) {
                cart.removeIf(item -> item.getProduct().getId() == productId);
                for (CartItem item : cart) {
                    newTotal += item.getProduct().getPrice() * item.getQuantity();
                }
                session.setAttribute("cart", cart);
            }

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                String sql = "DELETE FROM cart WHERE user_id=? AND product_id=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ps.setInt(2, productId);
                    ps.executeUpdate();
                }
            }

            json.put("success", true);
            json.put("newTotal", newTotal);
            out.print(json);

        } catch (Exception e) {
            e.printStackTrace();
            try {
                json.put("success", false);
                json.put("message", e.getMessage());
                out.print(json);
            } catch (Exception ignored) {}
        }
    }
}
