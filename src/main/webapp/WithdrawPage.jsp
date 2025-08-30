<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enomy-Finances - Withdraw Funds</title>
    <link rel="stylesheet" type="text/css" href="">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Header.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Footer.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/WithdrawPage.css">
</head>
<body>
    <header id="site-header" class="d-flex align-items-center justify-content-between p-3">
        <div class="hlogo">
            <a href="/Enomy-Finances-webapp">
                <img src="<%= request.getContextPath() %>/assets/ENLogoi.png" alt="Enomy-Finances Logo" class="hlogo-image hlogo-large">
                <img src="<%= request.getContextPath() %>/assets/ENLogo2i.png" alt="Enomy-Finances Logo" class="hlogo-image hlogo-small">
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

    <section class="withdraw-section">
        <div class="withdraw-container">
            <div class="d-flex align-items-center justify-content-between h2-container">
                <h2>Withdraw Funds</h2>
                <a href="Dashboard" class="back-btn">&lt; Back</a>
            </div>
            
            <!-- Display the currently selected investment's amount_invested -->
            <p class="account-amount">Amount in Account: <strong id="investmentAmount">Select an investment</strong></p>
            
            <!-- Investment selection dropdown -->            
            <form action="Withdraw" method="post">
                <div class="mb-3 investment-select">
                    <label for="accountNo" class="form-label">Select Investment</label>
                    <select id="accountNo" name="investmentId" class="form-control" required onchange="updateInvestmentAmount()">
                        <option value="">Select an Investment</option>
                        <c:forEach var="investment" items="${investments}">
                            <option value="${investment.investmentId}" data-amount="${investment.amountInvested}">
                                ${investment.investmentId} - ${investment.investmentType}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3 amount-withdraw">
                    <label for="amount" class="form-label">Amount to Withdraw</label>
                    <input type="number" id="amount" name="withdrawalAmount" class="form-control" min="1" required>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn btn-primary confirm-button">Withdraw</button>
                    <a href="Dashboard" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </section>

    <footer class="d-flex align-items-center justify-content-between p-3">
        <div class="flogo">
            <a href="/Enomy-Finances-webapp">
                <img src="<%= request.getContextPath() %>/assets/ENLogo4.png" alt="Enomy-Finance Logo" class="flogo-image flogo-large">
                <img src="<%= request.getContextPath() %>/assets/ENLogo4.png" alt="DoBu Martial Arts Logo" class="flogo-image flogo-small">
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
                <a href="#"><img src="<%= request.getContextPath() %>/assets/instagram-icon.png" class="icon"></a>
                <a href="#"><img src="<%= request.getContextPath() %>/assets/facebook-icon.png" class="icon"></a>
                <a href="#"><img src="<%= request.getContextPath() %>/assets/tiktok-icon.png" class="icon"></a>
                <a href="#"><img src="<%= request.getContextPath() %>/assets/x-icon.png" class="icon"></a>          
            </div>     
		</div>
	</footer>
	<script src="<%= request.getContextPath() %>/js/navigation.js"></script>
	<script src="<%= request.getContextPath() %>/js/DepositWithdraw.js"></script>
	</body>
</html>
