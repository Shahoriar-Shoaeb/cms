package com.coursemanagement.controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.coursemanagement.util.DatabaseConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

@WebServlet("/test-db")
public class TestDBServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        out.println("<html><body>");
        out.println("<h1>Database Connection Test</h1>");
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT 1")) {
            
            out.println("<p style='color: green'>✅ Database connection successful!</p>");
            
            // Test users table
            try (ResultSet users = stmt.executeQuery("SELECT COUNT(*) as count FROM users")) {
                if (users.next()) {
                    out.println("<p>Users in database: " + users.getInt("count") + "</p>");
                }
            }
            
        } catch (Exception e) {
            out.println("<p style='color: red'>❌ Database connection failed: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
        
        out.println("</body></html>");
    }
}