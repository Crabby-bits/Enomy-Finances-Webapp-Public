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
    <link rel = "stylesheet" type = "text/css" href="<%= request.getContextPath() %>/css/Homepage.css">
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
    
    <section class = "background-section text-center d-flex align-items-center justify-content-center">
        <div class = "overlay">
            <div>
                <h1 class = "wecometext"> "Redefining the Way You Manage Your Wealth." </h1>
             </div>   
        </div >
    </section>
    <section class = "CTA-background text-center d-flex align-items-center justify-content-center p-3">
        <div>
        	<h1 class = "CTA-text"> "Your Partner in Financial Growth" </h1>
        </div> 
        <div>
        	<a href="Dashboard" class = "btn btn-primary CTA-btn"> Get Started </a>
        </div>  
    </section>
    <section class = "separator"></section>
    <section class = "Aboutus-container text-center d-flex align-items-center justify-content-between p-2">
    	<div class = "Aboutus-image">

    	</div>
    	<div class = "Aboutus-part">
    		<h1>About Us</h1>
    		<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
    		Donec vel egestas dolor, nec dignissim metus. Donec augue elit, 
    		rhoncus ac sodales id, porttitor vitae est. Donec laoreet rutrum 
    		libero sed pharetra.
    		</p>
			<p>Donec vel egestas dolor, nec dignissim metus. Donec augue elit, 
			rhoncus ac sodales id, porttitor vitae est. Donec laoreet rutrum libero 
			sed pharetra. Duis a arcu convallis, gravida purus eget, mollis diam.</p>
    	</div>
    </section>
    <section class = "separator"></section>
    <section class="services-section text-center p-3">
        <h2 class="section-title">Our Services</h2>
        <div class="services-container d-flex flex-wrap justify-content-center">
            <div class="services">
                <img src="<%= request.getContextPath() %>/assets/Curconvicon.png" alt="Jiu Jitsu">
                <p>Currency Conversion</p>
            </div>
            <div class="services">
                <img src="<%= request.getContextPath() %>/assets/Savandinvicon.png" alt="Karate">
                <p>Savings and Investment</p>
            </div>
            <div class="services">
                <img src="<%= request.getContextPath() %>/assets/Finanalysticon.png" alt="Judo">
                <p>Financial Analysis</p>
        	</div>
        </div>
        <div class="button-container">
            <a href="Dashboard" class="btn btn-primary services-button">Get Started</a>
        </div>
    </section>
    <section class = "investment-section text-center p-3">
        <h3 class = "section-title">Investment Plan Offers</h3><br>
        <div class = "investment-container d-flex flex-wrap align-content-space-around justify-content-center">
            <div class = "investment">
                <div class = "investname-box">Basic Savings Plan</div>
                <div class = "content">
                    <p class = "normaltext">
                        Maximum Investment per year: 
                        <br>£ 20,000
                        <br>
                        <br>
						Minimum Monthly Investment:
						<br>£ 50
						<br>
						<br>
                        No Initial Investment lump sum
                        <br>
                        <br>
                        1.2% - 2.4% Predicted return per year
                        <br>
                        <br>
                        No Tax 
                        <br>
                        <br>
                        0.25% RBSX group fees per month	
                    </p> 
                </div>
            </div>   
            <div class = "investment">
                <div class = "investname-box">Savings Plan Plus</div>
                <div class = "content">
                    <p class = "normaltext">
                        Maximum Investment per year: 
                        <br>£ 30,000
                        <br>
                        <br>
						Minimum Monthly Investment:
						<br>£ 50
						<br>
						<br>
                        Minimum Initial Investment lump sum:
                        <br>£ 300
                        <br>
                        <br>
                        3% - 5.5% Predicted return per year
                        <br>
                        <br>
                        10% Estimated tax (> £ 12 000) 
                        <br>
                        <br>
                        0.3% RBSX group fees per month	
                    </p>
                </div>
            </div>  
            <div class = "investment">
                <div class = "investname-box">Managed Stock Investments</div>
                <div class = "content">
                    <p class = "normaltext">
                        No Maximum Investment
                        <br>
                        <br>
						Minimum Monthly Investment:
						<br>£ 150
						<br>
						<br>
                        Minimum Initial Investment lump sum:
                        <br>£ 1000
                        <br>
                        <br>
                        4% - 23% Predicted return per year
                        <br>
                        <br>
                        10% Estimated tax (> £ 12 000)
                        <br>20% Estimated tax (> 40 000) 
                        <br>
                        <br>
                        1.3% RBSX group fees per month	
                    </p>
                </div>
            </div>   
            <div class="button-container">
                <a href="Investment" class="btn btn-primary investments-button">Get Started</a>
            </div>
    	</div>
    </section>
    <section class = "join-section text-center d-flex align-items-center justify-content-center">
    	<div class = "overlay">
            <div>
                <h6 class = "wecometext"> Join now to start managing your finances smarter!</h6>
                <div class="button-container">
                    <a href="Dashboard" class="btn btn-primary services-button">Register</a>
                </div>  
        	</div >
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