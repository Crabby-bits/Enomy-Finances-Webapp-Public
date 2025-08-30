package com.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/Convert")
public class ConvertCurServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Hardcoded exchange rates (1 unit of each currency to GBP)
    private static final Map<String, Double> exchangeRates = new HashMap<>();
    
    static {
        exchangeRates.put("GBP", 1.00);
        exchangeRates.put("USD", 1.27);
        exchangeRates.put("EUR", 1.16);
        exchangeRates.put("BRL", 6.45);
        exchangeRates.put("JPY", 185.32);
        exchangeRates.put("TRY", 39.12);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp"); // Redirect to login page if not logged in
            return;
        }
        request.getRequestDispatcher("ConvertCur.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            response.getWriter().write("{\"error\": \"Unauthorized access. Please log in.\"}");
            return;
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        try {
            String fromCurrency = request.getParameter("fromCurrency");
            String toCurrency = request.getParameter("toCurrency");
            double amount = Double.parseDouble(request.getParameter("amount"));
            
            double convertedAmount = convertCurrency(amount, fromCurrency, toCurrency);
            
            String jsonResponse = String.format("{\"convertedAmount\": %.2f}", convertedAmount);
            response.getWriter().write(jsonResponse);
        } catch (Exception e) {
            response.getWriter().write("{\"error\": \"Invalid input or conversion error.\"}");
        }
    }
    
    private double convertCurrency(double amount, String from, String to) {
        if (!exchangeRates.containsKey(from) || !exchangeRates.containsKey(to)) {
            throw new IllegalArgumentException("Invalid currency code");
        }
        
        double amountInGBP = amount / exchangeRates.get(from); // Convert to GBP first
        return amountInGBP * exchangeRates.get(to); // Convert from GBP to target currency
    }
}
