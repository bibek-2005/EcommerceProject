package com.giet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/ecommerce";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Bibek2006@@@";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name").trim();
        String email = request.getParameter("email").trim();
        String phone = request.getParameter("phone").trim();
        String password = request.getParameter("password").trim();

        if (name.isEmpty() || email.isEmpty() || phone.isEmpty() || password.isEmpty()) {
            out.println("<h3 style='color:red;'>All fields are required!</h3>");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement ps = conn.prepareStatement(
                         "INSERT INTO users (name, email, phone, password) VALUES (?, ?, ?, ?)")) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, phone);
                ps.setString(4, password);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    response.sendRedirect("login.jsp?message=Registration successful! Please login.");
                } else {
                    out.println("<h3 style='color:red;'>Registration failed. Please try again!</h3>");
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            if (e instanceof SQLException && ((SQLException)e).getErrorCode() == 1062) {
                out.println("<h3 style='color:red;'>Email already registered. Please login!</h3>");
            } else {
                out.println("<h3 style='color:red;'>Database error: " + e.getMessage() + "</h3>");
            }
        }
    }
}
