package com.servlets;

import com.models.Investment;
import com.utils.DatabaseManager;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/Withdraw")
public class WithdrawServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        List<Investment> investments = new ArrayList<>();

        try (Connection conn = DatabaseManager.getConnection()) {
            String sql = "SELECT investment_id, investment_type, return_rate, amount_invested FROM investment WHERE user_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, userId);
                try (ResultSet rs = stmt.executeQuery()) {
                    while (rs.next()) {
                        Investment investment = new Investment();
                        investment.setInvestmentId(rs.getInt("investment_id"));
                        investment.setInvestmentType(rs.getString("investment_type"));
                        investment.setReturnRate(rs.getDouble("return_rate"));
                        investment.setAmountInvested(rs.getBigDecimal("amount_invested"));
                        investments.add(investment);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("investments", investments);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WithdrawPage.jsp");
        dispatcher.forward(request, response);
    }
        
        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("userId") == null) {
                response.sendRedirect(request.getContextPath() + "/Login.jsp");
                return;
            }

            int userId = (Integer) session.getAttribute("userId");
            int investmentId = Integer.parseInt(request.getParameter("investmentId"));
            BigDecimal withdrawalAmount = new BigDecimal(request.getParameter("withdrawalAmount"));
            
            System.out.println("User ID: " + userId);
            System.out.println("Investment ID: " + investmentId);
            System.out.println("Withdrawal Amount: " + withdrawalAmount);

            try (Connection conn = DatabaseManager.getConnection()) {
                String sql = "UPDATE investment SET amount_invested = amount_invested - ? WHERE investment_id = ? AND user_id = ? AND amount_invested >= ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setBigDecimal(1, withdrawalAmount);
                    stmt.setInt(2, investmentId);
                    stmt.setInt(3, userId);
                    stmt.setBigDecimal(4, withdrawalAmount);
                    int updated = stmt.executeUpdate();
                    if (updated > 0) {
                        request.setAttribute("message", "Withdrawal successful.");
                    } else {
                        request.setAttribute("error", "Insufficient balance or invalid investment.");
                    }
                }
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("error", "Database error during withdrawal.");
            }

            response.sendRedirect(request.getContextPath() + "/Dashboard");

    }
}
