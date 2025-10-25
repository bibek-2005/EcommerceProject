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

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/ecommerce";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Bibek2006@@@";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Fetch user details
            PreparedStatement psUser = conn.prepareStatement("SELECT name, email, phone FROM users WHERE id = ?");
            psUser.setInt(1, userId);
            ResultSet rsUser = psUser.executeQuery();
            if (rsUser.next()) {
                request.setAttribute("userName", rsUser.getString("name"));
                request.setAttribute("userEmail", rsUser.getString("email"));
                request.setAttribute("userPhone", rsUser.getString("phone"));
            }

            // Fetch all addresses for this user
            PreparedStatement psAddress = conn.prepareStatement(
                    "SELECT id, address_line, city, state, postal_code, country FROM address WHERE user_id = ?");
            psAddress.setInt(1, userId);
            ResultSet rsAddress = psAddress.executeQuery();

            List<String[]> addresses = new ArrayList<>();
            while (rsAddress.next()) {
                addresses.add(new String[]{
                        rsAddress.getString("id"),
                        rsAddress.getString("address_line"),
                        rsAddress.getString("city"),
                        rsAddress.getString("state"),
                        rsAddress.getString("postal_code"),
                        rsAddress.getString("country")
                });
            }

            request.setAttribute("addresses", addresses);

            rsUser.close();
            psUser.close();
            rsAddress.close();
            psAddress.close();
            conn.close();

            request.getRequestDispatcher("/Profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            if ("add".equals(action)) {
                // Add a new address
                String line = request.getParameter("address_line");
                String city = request.getParameter("city");
                String state = request.getParameter("state");
                String postal = request.getParameter("postal_code");
                String country = request.getParameter("country");

                String sql = "INSERT INTO address (user_id, address_line, city, state, postal_code, country) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                ps.setString(2, line);
                ps.setString(3, city);
                ps.setString(4, state);
                ps.setString(5, postal);
                ps.setString(6, country);
                ps.executeUpdate();
                ps.close();

            } else if ("delete".equals(action)) {
                // Remove an address
                int addressId = Integer.parseInt(request.getParameter("address_id"));
                String sql = "DELETE FROM address WHERE id = ? AND user_id = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, addressId);
                ps.setInt(2, userId);
                ps.executeUpdate();
                ps.close();
            }

            conn.close();
            response.sendRedirect(request.getContextPath() + "/profile");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
