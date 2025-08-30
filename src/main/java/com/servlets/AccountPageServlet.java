package com.servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@SuppressWarnings("serial")
@WebServlet("/Account")
public class AccountPageServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Optionally, retrieve the session to check if a user is logged in
    	HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            // If no user is logged in, redirect to login page
            response.sendRedirect("Login.jsp");
            return;
        }
        
        String firstName = (String) session.getAttribute("userFirstName");
        String lastName = (String) session.getAttribute("userLastName");
        String email = (String) session.getAttribute("userEmail");
        String userId = String.valueOf(session.getAttribute("userId"));

        request.setAttribute("userFirstName", firstName);
        request.setAttribute("userLastName", lastName);
        request.setAttribute("userEmail", email);
        request.setAttribute("userId", userId);
        
        // Forward the request to Homepage.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("/AccountPage.jsp");
        dispatcher.forward(request, response);
    }
}