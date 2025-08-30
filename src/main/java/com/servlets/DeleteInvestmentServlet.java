package com.servlets;

import com.utils.DatabaseManager;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/DeleteInvestment")
public class DeleteInvestmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }
        
        int userId = (Integer) session.getAttribute("userId");
        int investmentId = Integer.parseInt(request.getParameter("investmentId"));
        
        try (Connection conn = DatabaseManager.getConnection()) {
            String sql = "DELETE FROM investment WHERE investment_id = ? AND user_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, investmentId);
                stmt.setInt(2, userId);
                int updated = stmt.executeUpdate();
                
                if (updated > 0) {
                    request.setAttribute("message", "Investment deleted successfully.");
                } else {
                    request.setAttribute("error", "Failed to delete investment. Insufficient balance or invalid investment.");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error during deletion.");
        }
        
        // Redirect to the Dashboard page (which will show the updated list)
        RequestDispatcher dispatcher = request.getRequestDispatcher("/Dashboard");
        dispatcher.forward(request, response);
    }
}