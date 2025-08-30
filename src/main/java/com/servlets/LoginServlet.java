package com.servlets;

import com.utils.DatabaseManager;
import java.io.IOException; 
import java.sql.*;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    RequestDispatcher dispatcher = request.getRequestDispatcher("/Login.jsp");
	    dispatcher.forward(request, response);
	}
	
	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String accountType = request.getParameter("acctype"); // Get the selected account type

        // Variables for table name and column names
        String tableName;
        String idColumn;
        String firstNameColumn;
        String lastNameColumn = "last_name";
        String emailColumn = "email";

        // Determine which table and columns to use
        switch (accountType) {
            case "Staff":
                tableName = "staff";
                idColumn = "staff_id";
                firstNameColumn = "name";
                break;
            case "Admin":
                tableName = "admin";
                idColumn = "admin_id";
                firstNameColumn = "name";
                break;
            default: // Default to "User"
                tableName = "user";
                idColumn = "user_id";
                firstNameColumn = "first_name";
                break;
        }

        // Hash the input password before checking
        String hashedPassword = hashPassword(password);

        try (Connection conn = DatabaseManager.getConnection();
             PreparedStatement stmt = conn.prepareStatement(
            		 "SELECT " + idColumn + ", " + firstNameColumn + ", " + lastNameColumn + ", " + emailColumn + " FROM " + tableName + " WHERE email = ? AND password = ?")) {

            stmt.setString(1, email);
            stmt.setString(2, hashedPassword);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                // Login successful - create session
                HttpSession session = request.getSession();
                session.setAttribute("userId", rs.getInt(idColumn));
                session.setAttribute("userFirstName", rs.getString(firstNameColumn));
                session.setAttribute("userLastName", rs.getString(lastNameColumn));
                session.setAttribute("userEmail", rs.getString(emailColumn));
                session.setAttribute("accountType", accountType);

                // Redirect based on account type
                if (accountType.equals("Staff")) {
                    response.sendRedirect("StaffDashboard");
                } else if (accountType.equals("Admin")) {
                    response.sendRedirect("AdminDashboard");
                } else {
                    response.sendRedirect("Dashboard");
                }
            } else {
                // Login failed
                request.setAttribute("error", "Invalid email or password.");
                request.getRequestDispatcher("/Login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/Login.jsp").forward(request, response);
        }
    }

    // Reuse the same SHA-256 hashing method
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedBytes = md.digest(password.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hashedBytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Error hashing password", e);
        }
    }
}