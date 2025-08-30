<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enomy-Finances</title>
    <link rel = "stylesheet" type = "text/css" href = "">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/Header.css">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/Footer.css">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/AccountPage.css">
</head>
<body>	
    <header id = "site-header" class="d-flex align-items-center justify-content-between p-3">
        <div class="hlogo">
            <a href="/Enomy-Finances-webapp">
            <img src="<%= request.getContextPath() %>/assets/ENLogoi.png" alt="Enomy-Finances Logo" class="hlogo-image hlogo-large">
            <img src="<%= request.getContextPath() %>/assets/ENLogo2i.png" alt="Enomy-Finances Logo" class="hhogo-image hlogo-small"> <!-- Small Logo -->
            </a>
        </div>
    
        <nav class="nav-links">
            <a href="Dashboard" class="header-buttons">Dashboard</a>
            <a href="Dashboard?tab=investment" class="header-buttons">Investment</a>
            <a href="Convert" class="header-buttons">Convert Money</a>
            <c:choose>
            	<c:when test="${not empty sessionScope.userFirstName}">
                	<a href="Account" class="findus-btn">Account</a>
            	</c:when>
            	<c:otherwise>
                	<a href="Register" class="findus-btn">Login/Register</a>
           		</c:otherwise>
        	</c:choose>
        </nav>
        
        <div class="hamburger d-lg-none" onclick="toggleMenu()">☰</div>
    </header>
    
    <section class="account-section container mt-4">
    	<h1>YOUR ACCOUNT</h1>
    	<p><strong>First Name:</strong> ${userFirstName}</p>
        <p><strong>Last Name:</strong> ${sessionScope.userLastName}</p>
        <p><strong>Email:</strong> ${sessionScope.userEmail}</p>
    	<div class="password-change mb-3">
            <p><strong>Password:</strong></p>
            <button id="changePasswordBtn" class="btn btn-secondary">Change Password</button>
            <!-- Hidden Password Change Form --> 
            <div id="passwordForm" class="change-password-form">
                <form action="ChangePassword" method="post">
                    <input type="password" name="oldPassword" placeholder="Old Password" required>
                    <input type="password" name="newPassword" placeholder="New Password" required>
                    <button type="submit" class="btn btn-success">Submit</button>
                    <button type="button" id="cancelBtn" class="btn btn-secondary">Cancel</button>
                </form>
            </div>
        </div>
    	<p><strong>User ID:</strong> ${sessionScope.userId}</p>
    	<button class="btn btn-primary logout-btn" onclick="window.location.href='Logout'">Log Out</button>
    </section>
    
    <footer class="d-flex align-items-center justify-content-between p-3">
        <div class="flogo">
            <a href="/Enomy-Finances-webapp">
            <img src="<%= request.getContextPath() %>/assets/ENLogo4.png" alt="Enomy-Finance Logo" class="flogo-image flogo-large"> <!-- Large Logo -->
            <img src="<%= request.getContextPath() %>/assets/ENLogo4.png" alt="DoBu Martial Arts Logo" class="flogo-image flogo-small"> <!-- Small Logo -->
            </a>
        </div>
    
        <nav class="footer-nav">
            <a href="Dashboard" class="footer-btn">Dashboard</a>
            <a href="Dashboard?tab=investment" class="footer-btn">Investment</a>
            <a href="Convert" class="footer-btn">Convert Money</a>
            <c:choose>
            	<c:when test="${not empty sessionScope.userName}">
                	<a href="Account" class="prifooter-btn">Account</a>
            	</c:when>
            	<c:otherwise>
                	<a href="Register" class="prifooter-btn">Login/Register</a>
           		</c:otherwise>
        	</c:choose>
        </nav>

        <div class="footer-social">
            <p>Follow us</p>
            <div class="social-icons">
                <a href="#">
                    <img src="<%= request.getContextPath() %>/assets/instagram-icon.png" class = "icon">
                </a>
                <a href="#">
                    <img src="<%= request.getContextPath() %>/assets/facebook-icon.png" class = "icon">
                </a>
                <a href="#">
                    <img src="<%= request.getContextPath() %>/assets/tiktok-icon.png" class = "icon">
                </a>
                <a href="#">
                    <img src="<%= request.getContextPath() %>/assets/x-icon.png" class = "icon">
                </a>
            </div>
        </div> 
    </footer>
    <script src="<%= request.getContextPath() %>/js/navigation.js"></script>
    <script src="<%= request.getContextPath() %>/js/PasswordForm.js"></script>
</body>
</html>