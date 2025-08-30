<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enomy-Finances</title>
    <link rel = "stylesheet" type = "text/css" href = "">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/Header.css">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/Footer.css">
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/Register.css">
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
    
    <section class="register-form-section text-center d-flex align-items-center justify-content-center">
        <div class="register-container justify-content-spaced-around">
            <h1 class="heading-text">Register</h1>
            
            <!-- Updated Form to send data to RegisterServlet -->
            <form action="Register" method="post">
                <div class="name-container">
                    <label for="firstName">First Name</label>
                    <input type="text" id="firstName" name="firstName" required>
                </div>
                
                <div class="name-container">
                    <label for="lastName">Last Name</label>
                    <input type="text" id="lastName" name="lastName" required>
                </div>
                
                <div class="email-container">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="password-container">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                
                <div class="repassword-container">
                    <label for="repassword">Re-Password</label>
                    <input type="password" id="repassword" name="repassword" required>
                </div>
				<div>
					<p class = "normal-text"> Already have an account?
					<a href="Login" class="hyperlink-btn">Log in here</a>
					</p>
				</div>
                <!-- Submit button inside the form -->
                <button type="submit" class="register-button">Register</button>
            </form>
        </div>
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
</body>
</html>