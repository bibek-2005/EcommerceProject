package com.giet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/AddAddressServlet")
public class AddAddressServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        if(userId == null){
            response.sendRedirect("login.jsp");
            return;
        }

        String line = request.getParameter("address_line");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String postal = request.getParameter("postal_code");
        String country = request.getParameter("country");

        String DB_URL = "jdbc:mysql://localhost:3306/ecommerce";
        String DB_USER = "root";
        String DB_PASSWORD = "Bibek2006@@@";

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            String sql = "INSERT INTO addresses(user_id,address_line,city,state,postal_code,country) VALUES(?,?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1,userId);
            ps.setString(2,line);
            ps.setString(3,city);
            ps.setString(4,state);
            ps.setString(5,postal);
            ps.setString(6,country);
            ps.executeUpdate();
            ps.close();
            conn.close();
        }catch(Exception e){ e.printStackTrace(); }

        response.sendRedirect("profile.jsp");
    }
}
