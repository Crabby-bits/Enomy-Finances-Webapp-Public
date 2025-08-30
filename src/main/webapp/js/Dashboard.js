document.addEventListener("DOMContentLoaded", function () {
    // Attach tab click event listeners
    document.querySelectorAll('.tab').forEach(button => {
        button.addEventListener('click', function(event) {
            showTab(this.getAttribute('data-tab'), event);
        });
    });

    // Attach event listener to the investment dropdown
    const dropdown = document.getElementById("investmentSelect");
    if (dropdown) {
        dropdown.addEventListener("change", updateInvestmentDetails);
    } else {
        console.error("Dropdown with id 'investmentSelect' not found.");
    }

    // Check if the URL contains an investmentId parameter and pre-select that investment
    const urlParams = new URLSearchParams(window.location.search);
    const selectedInvestmentId = urlParams.get("investmentId");
    if (selectedInvestmentId && dropdown) {
        dropdown.value = selectedInvestmentId;  // Pre-select the investment by ID
        updateInvestmentDetails();              // Update the details accordingly
    }
});

function showTab(tabId, event) {
    // Hide both investment-list and investment detail sections
    document.getElementById('investment-list').classList.add('hidden');
    document.getElementById('investment').classList.add('hidden');
    
    // Show the desired tab section
    document.getElementById(tabId).classList.remove('hidden');

    // Update active class on tabs
    document.querySelectorAll('.tab').forEach(btn => btn.classList.remove('active'));
    event.target.classList.add('active');
}

function updateInvestmentDetails() {
    const dropdown = document.getElementById("investmentSelect");
    const selectedInvestmentId = dropdown.value;
    
    // Look up the selected investment by its ID (assuming 'investments' is a global array set from the JSP)
    const investment = investments.find(inv => inv.investmentId == selectedInvestmentId);
    
	console.log("Selected investment:", investment);
	
    if (!investment) {
        console.warn("No investment found for selected ID:", selectedInvestmentId);
        return;
    }
    
    // Update the investment detail fields
    document.getElementById("investmentId").textContent = investment.investmentId;
    document.getElementById("investmentType").textContent = investment.investmentType;
    document.getElementById("amountInvested").textContent = investment.amountInvested;
    document.getElementById("returnRate").textContent = investment.returnRate;
    
    document.getElementById("grossProfit1Y").textContent = investment.grossProfit1Y;
    document.getElementById("grossProfit5Y").textContent = investment.grossProfit5Y;
    document.getElementById("grossProfit10Y").textContent = investment.grossProfit10Y;
    
    document.getElementById("fees1Y").textContent = investment.fees1Y;
    document.getElementById("fees5Y").textContent = investment.fees5Y;
    document.getElementById("fees10Y").textContent = investment.fees10Y;
    
    document.getElementById("tax1Y").textContent = investment.tax1Y;
    document.getElementById("tax5Y").textContent = investment.tax5Y;
    document.getElementById("tax10Y").textContent = investment.tax10Y;
    
    document.getElementById("netProfit1Y").textContent = investment.netProfit1Y;
    document.getElementById("netProfit5Y").textContent = investment.netProfit5Y;
    document.getElementById("netProfit10Y").textContent = investment.netProfit10Y;
}
