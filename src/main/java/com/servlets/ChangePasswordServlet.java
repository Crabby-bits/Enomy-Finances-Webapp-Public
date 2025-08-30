package com.servlets;

import com.utils.DatabaseManager;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.*;

@SuppressWarnings("serial")
@WebServlet("/ChangePassword")
public class ChangePasswordServlet extends HttpServlet {
	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }
        
        int userId = (Integer) session.getAttribute("userId");
        String oldPasswordInput = request.getParameter("oldPassword");
        String newPasswordInput = request.getParameter("newPassword");
        
        // Hash the provided passwords
        String hashedOldPassword = hashPassword(oldPasswordInput);
        String hashedNewPassword = hashPassword(newPasswordInput);
        
        try (Connection conn = DatabaseManager.getConnection()) {
            // Retrieve the stored password from the database
            String selectSql = "SELECT password FROM user WHERE user_id = ?";
            try (PreparedStatement selectStmt = conn.prepareStatement(selectSql)) {
                selectStmt.setInt(1, userId);
                try (ResultSet rs = selectStmt.executeQuery()) {
                    if (rs.next()) {
                        String storedPassword = rs.getString("password");
                        if (!storedPassword.equals(hashedOldPassword)) {
                            request.setAttribute("error", "Old password does not match.");
                            RequestDispatcher dispatcher = request.getRequestDispatcher("/AccountPage.jsp");
                            dispatcher.forward(request, response);
                            return;
                        }
                    } else {
                        request.setAttribute("error", "User not found.");
                        RequestDispatcher dispatcher = request.getRequestDispatcher("/AccountPage.jsp");
                        dispatcher.forward(request, response);
                        return;
                    }
                }
            }
            
            // Update the password in the database
            String updateSql = "UPDATE user SET password = ? WHERE user_id = ?";
            try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                updateStmt.setString(1, hashedNewPassword);
                updateStmt.setInt(2, userId);
                int rowsUpdated = updateStmt.executeUpdate();
                if (rowsUpdated > 0) {
                    request.setAttribute("message", "Password updated successfully.");
                } else {
                    request.setAttribute("error", "Password update failed.");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        }
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/AccountPage.jsp");
        dispatcher.forward(request, response);
    }
    
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedBytes = md.digest(password.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hashedBytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch(NoSuchAlgorithmException e) {
            throw new RuntimeException("Error hashing password", e);
        }
    }
}