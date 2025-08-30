<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enomy-Finances</title>
    <link rel="stylesheet" type="text/css" href="">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Header.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Footer.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/UserDashboard.css">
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
    
    <section class="dashboard-container">
        <h2>Hello, <span class="username">${userFirstName}</span>!</h2>
        <div class="tabs">
            <button class="tab active" data-tab="investment-list">Accounts</button>
            <button class="tab" data-tab="investment">Investment</button>
        </div>
        <!-- Accounts Interface -->	
        <div class="content-section" id="investment-list">
    <c:choose>
        <c:when test="${empty investments}">
            <p>You have no investments available.</p>
        </c:when>
        <c:otherwise>
            <c:forEach var="investment" items="${investments}">
                <div class="investment-box-sum d-flex align-items-center justify-content-between p-3">
                    <div class="info-container">
                        <p><strong>Investment ID:</strong> ${investment.investmentId}</p>
                        <p><strong>Type:</strong> ${investment.investmentType}</p>
                        <p class="p-xlarge"><strong>Amount Invested:</strong> £ ${investment.amountInvested}</p>
                    </div>
                    <div class="btn-container">
                        <a href="Deposit" class="btn-action closed-btn">Add Funds</a>
                        <a href="Withdraw" class="btn-action closed-btn">Withdraw Funds</a>
                        <a href="Dashboard?tab=investment&amp;investmentId=${investment.investmentId}" class="btn-action closed-btn inv">View Investment</a>
                        <a href="DeleteInvestment?investmentId=${investment.investmentId}" 
   						class="delete-link" 
   						onclick="return confirm('Are you sure you want to delete this investment?');">
    					Delete Investment
						</a>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>
        
        <!-- Investment Interface -->
        <div class="content-section hidden" id="investment">
    <c:choose>
        <c:when test="${empty investments}">
            <p>You have no investments available.</p>
        </c:when>
        <c:otherwise>
            <div class="selection-part">
    <label for="investmentSelect"><strong>Select Investment:</strong></label>
    <select id="investmentSelect" name="investmentId" class="form-control	" onchange="updateInvestmentDetails()" required>
        <option value="">Select an Investment</option>
        <c:forEach var="investment" items="${investments}">
            <option value="${investment.investmentId}" 
                    data-amount="${investment.amountInvested}" 
                    data-investmenttype="${investment.investmentType}" 
                    data-returnrate="${investment.returnRate}" 
                    data-grossprofit1Y="${investment.grossProfit1Y}" 
                    data-grossprofit5Y="${investment.grossProfit5Y}" 
                    data-grossprofit10Y="${investment.grossProfit10Y}" 
                    data-fees1Y="${investment.fees1Y}" 
                    data-fees5Y="${investment.fees5Y}" 
                    data-fees10Y="${investment.fees10Y}" 
                    data-tax1Y="${investment.tax1Y}" 
                    data-tax5Y="${investment.tax5Y}" 
                    data-tax10Y="${investment.tax10Y}" 
                    data-netprofit1Y="${investment.netProfit1Y}" 
                    data-netprofit5Y="${investment.netProfit5Y}" 
                    data-netprofit10Y="${investment.netProfit10Y}">Investment No: ${investment.investmentId} - ${investment.investmentType}</option>
                            </c:forEach>
                                </select>
                                </div>


            <!-- Investment Details -->
            <c:set var="investment" value="${investments[0]}"/>
            <div class="investment-box" id="investmentDetails">
                <p><strong>Investment No:</strong> <span id="investmentId">${investment.investmentId}</span></p>
                <p><strong>Type:</strong> <span id="investmentType">${investment.investmentType}</span></p>
                <p><strong>Amount Invested:</strong> £ <span id="amountInvested">${investment.amountInvested}</span></p>
                <p><strong>Expected Return:</strong> % <span id="returnRate">${investment.returnRate}</span></p>
                
                <h1 class = "p-xlarge center">EXPECTED RETURNS</h1>
                
                <div class="bar-chart-container">
    				<div class="bar1" style="height: 20%;"></div>
    				<div class="bar2" style="height: 50%;"></div>
    				<div class="bar3" style="height: 90%;"></div>
				</div>
				<div class = "chart-info">
					<div><p><strong>1 year</strong><br> £ <span id="grossProfit1Y">${investment.grossProfit1Y}</span> </p></div>
					<div><p><strong>5 years</strong><br> £ <span id="grossProfit5Y">${investment.grossProfit5Y}</span> </p></div>
					<div><p><strong>10 years</strong><br> £ <span id="grossProfit10Y">${investment.grossProfit10Y}</span> </p></div>
				</div>
                
                <!-- Profit Calculation Table -->
                <div class="profit-table">
                <h1 class = "p-xlarge center around-margin">Detailed Profit Calculation</h1>
                    <table class="table">
                        <thead>
                            <tr>
                                <th></th>
                                <th>1 Year</th>
                                <th>5 Years</th>
                                <th>10 Years</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Gross Profit</td>
                                <td>£ <span id="grossProfit1Y">${investment.grossProfit1Y}</span></td>
                                <td>£ <span id="grossProfit5Y">${investment.grossProfit5Y}</span></td>
                                <td>£ <span id="grossProfit10Y">${investment.grossProfit10Y}</span></td>
                            </tr>
                            <tr>
                                <td>Total Fees</td>
                                <td>£ <span id="fees1Y">${investment.fees1Y}</span></td>
                                <td>£ <span id="fees5Y">${investment.fees5Y}</span></td>
                                <td>£ <span id="fees10Y">${investment.fees10Y}</span></td>
                            </tr>
                            <tr>
                                <td>Total Taxed</td>
                                <td>£ <span id="tax1Y">${investment.tax1Y}</span></td>
                                <td>£ <span id="tax5Y">${investment.tax5Y}</span></td>
                                <td>£ <span id="tax10Y">${investment.tax10Y}</span></td>
                            </tr>
                            <tr class="total">
                                <td>Total Profit</td>
                                <td>£ <span id="netProfit1Y">${investment.netProfit1Y}</span></td>
                                <td>£ <span id="netProfit5Y">${investment.netProfit5Y}</span></td>
                                <td>£ <span id="netProfit10Y">${investment.netProfit10Y}</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Store Investments Data in JavaScript -->
            <script>
                const investments = [
                    <c:forEach var="investment" items="${investments}" varStatus="loop">
                        {
                            investmentId: "${investment.investmentId}",
                            investmentType: "${investment.investmentType}",
                            amountInvested: "${investment.amountInvested}",
                            returnRate: "${investment.returnRate}",
                            grossProfit1Y: "${investment.grossProfit1Y}",
                            grossProfit5Y: "${investment.grossProfit5Y}",
                            grossProfit10Y: "${investment.grossProfit10Y}",
                            fees1Y: "${investment.fees1Y}",
                            fees5Y: "${investment.fees5Y}",
                            fees10Y: "${investment.fees10Y}",
                            tax1Y: "${investment.tax1Y}",
                            tax5Y: "${investment.tax5Y}",
                            tax10Y: "${investment.tax10Y}",
                            netProfit1Y: "${investment.netProfit1Y}",
                            netProfit5Y: "${investment.netProfit5Y}",
                            netProfit10Y: "${investment.netProfit10Y}"
                        }<c:if test="${!loop.last}">,</c:if>
                    </c:forEach>
                ];
            </script>
        </c:otherwise>
    </c:choose>
    <div class="inv-btn-container d-flex align-items-center justify-content-center p-3">
      		<a href="Deposit" class="btn-action closed-btn">Add Funds</a>
        	<a href="Withdraw" class="btn-action closed-btn">Withdraw Funds</a>
   	</div>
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
    <script src="<%= request.getContextPath() %>/js/Dashboard.js"></script>
</body>
</html>
