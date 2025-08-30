<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enomy-Finances</title>
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Header.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Footer.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/ConvertCur.css">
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
    
    <section class="container mt-4">
        <h2>Convert Currency</h2>
        <div class="conversion-form">
            <div class="row">
                <div class="col-md-6">
                    <label for="fromCurrency">From:</label>
                    <select id="fromCurrency" class="form-control">
                        <option value="GBP">GBP</option>
                        <option value="USD">USD</option>
                        <option value="EUR">EUR</option>
                        <option value="BRL">BRL</option>
                        <option value="JPY">JPY</option>
                        <option value="TRY">TRY</option>
                    </select>
                    <input type="number" id="amountInput" class="form-control mt-2" placeholder="Amount">
                </div>
                <div class="col-md-6">
                    <label for="toCurrency">To:</label>
                    <select id="toCurrency" class="form-control">
                        <option value="GBP">GBP</option>
                        <option value="USD">USD</option>
                        <option value="EUR">EUR</option>
                        <option value="BRL">BRL</option>
                        <option value="JPY">JPY</option>
                        <option value="TRY">TRY</option>
                    </select>
                    <input type="number" id="convertedAmount" class="form-control mt-2" placeholder="Converted Amount" readonly>
                </div>
            </div>
        </div>

        <div class="fees mt-3">
            <p><strong>Fees</strong></p>
            <p>Conversion Fee: <span id="conversionFee">0.00 (3.5%)</span></p>
        </div>

        <div class="converted-funds mt-3">
            <p><strong>Actual Converted Funds</strong></p>
            <p id="actualFunds">0.00</p>
        </div>

        <div class="mt-4 btn-container">
            <button id="convertBtn" class="btn btn-primary">Convert & Deposit</button>
            <button class="btn btn-secondary" onclick="window.location.href='Dashboard'">Cancel</button>
        </div>
    </section>

    <footer class="d-flex align-items-center justify-content-between p-3">
        <div class="flogo">
            <a href="<%= request.getContextPath() %>">
                <img src="<%= request.getContextPath() %>/assets/ENLogo4.png" alt="Enomy-Finance Logo" class="flogo-image flogo-large">
                <img src="<%= request.getContextPath() %>/assets/ENLogo4.png" alt="Enomy-Finance Logo" class="flogo-image flogo-small">
            </a>
        </div>
    
        <nav class="footer-nav">
            <a href="Dashboard" class="footer-btn">Dashboard</a>
            <a href="Investment" class="footer-btn">Investment</a>
            <a href="Convert" class="footer-btn">Convert Money</a>
            <a href="Account" class="prifooter-btn">Account</a>
        </nav>
    
        <div class="footer-social">
            <p>Follow us</p>
            <div class="social-icons">
                <a href="#"><img src="<%= request.getContextPath() %>/assets/instagram-icon.png" class="icon"></a>
                <a href="#"><img src="<%= request.getContextPath() %>/assets/facebook-icon.png" class="icon"></a>
                <a href="#"><img src="<%= request.getContextPath() %>/assets/tiktok-icon.png" class="icon"></a>
                <a href="#"><img src="<%= request.getContextPath() %>/assets/x-icon.png" class="icon"></a>
            </div>
        </div> 
    </footer>

    <script src="<%= request.getContextPath() %>/js/navigation.js"></script>
    <script src="<%= request.getContextPath() %>/js/CurrencyConvert.js"></script>
</body>
</html>
