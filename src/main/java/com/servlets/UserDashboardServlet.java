package com.servlets;

import com.models.Investment;
import com.utils.DatabaseManager;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/Dashboard")
public class UserDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        
        int userId = (Integer) session.getAttribute("userId");
        List<Investment> investments = new ArrayList<>();
        
        try (Connection conn = DatabaseManager.getConnection()) {
            // Retrieve account information
            
            // Retrieve investment information
            String sqlInvestments = "SELECT investment_id, investment_type, return_rate, amount_invested FROM investment WHERE user_id = ?";
            try (PreparedStatement stmtInv = conn.prepareStatement(sqlInvestments)) {
                stmtInv.setInt(1, userId);
                ResultSet rsInv = stmtInv.executeQuery();
                while (rsInv.next()) {
                    Investment inv = new Investment();
                    inv.setInvestmentId(rsInv.getInt("investment_id"));
                    inv.setInvestmentType(rsInv.getString("investment_type"));
                    inv.setReturnRate(rsInv.getDouble("return_rate"));
                    inv.setAmountInvested(rsInv.getBigDecimal("amount_invested"));

                    // Compute predicted returns
                    computeInvestmentReturns(inv);
                    
                    investments.add(inv);
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        request.setAttribute("investments", investments);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/UserDashboard.jsp");
        dispatcher.forward(request, response);
    }
    
    private void computeInvestmentReturns(Investment inv) {

        double rate = inv.getReturnRate() / 100.0; // Convert percentage to decimal
        double principal = inv.getAmountInvested().doubleValue();
        String type = inv.getInvestmentType();

        int[] yearsArray = {1, 5, 10};
        for (int yr : yearsArray) {
            double totalValue = principal * Math.pow(1 + rate, yr);
            double grossProfit = totalValue - principal;

            double feeRate = 0.0;
            double tax = 0.0;
            double fees = 0.0;

            // Set fee rates based on investment type
            if (type.equalsIgnoreCase("BASIC")) {
                feeRate = 0.003;  // 0.3% per year
            } else if (type.equalsIgnoreCase("PLUS")) {
                feeRate = 0.0036; // 0.36% per year
            } else if (type.equalsIgnoreCase("MANAGED")) {
                feeRate = 0.013;  // 1.3% per year
            }

            // **Fix: Calculate fees based on Gross Profit instead of being a fixed amount**
            fees = feeRate * grossProfit;
            
            // **Fix: Correct tax calculation**
            if (grossProfit > 12000) {
                if (grossProfit <= 40000) {
                    tax = 0.1 * (grossProfit - 12000);
                } else {
                    tax = 0.1 * (40000 - 12000) + 0.2 * (grossProfit - 40000);
                }
            }

            // Ensure we don't get negative net profit (set a minimum of £0)
            double netProfit = Math.max(grossProfit - fees - tax, 0);

            // Format numbers before storing
            String formattedGrossProfit = String.format("%.2f", grossProfit);
            String formattedTax = String.format("%.2f", tax);
            String formattedNetProfit = String.format("%.2f", netProfit);
            String formattedFees = String.format("%.2f", fees);

            // Save computed values
            if (yr == 1) {
                inv.setGrossProfit1Y(Double.parseDouble(formattedGrossProfit));
                inv.setTax1Y(Double.parseDouble(formattedTax));
                inv.setNetProfit1Y(Double.parseDouble(formattedNetProfit));
                inv.setFees1Y(Double.parseDouble(formattedFees));
            } else if (yr == 5) {
                inv.setGrossProfit5Y(Double.parseDouble(formattedGrossProfit));
                inv.setTax5Y(Double.parseDouble(formattedTax));
                inv.setNetProfit5Y(Double.parseDouble(formattedNetProfit));
                inv.setFees5Y(Double.parseDouble(formattedFees));
            } else if (yr == 10) {
                inv.setGrossProfit10Y(Double.parseDouble(formattedGrossProfit));
                inv.setTax10Y(Double.parseDouble(formattedTax));
                inv.setNetProfit10Y(Double.parseDouble(formattedNetProfit));
                inv.setFees10Y(Double.parseDouble(formattedFees));
            }
        }
    }
}
