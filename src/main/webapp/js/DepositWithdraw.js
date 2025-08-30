console.log("withdrawDropdown.js loaded");

document.addEventListener("DOMContentLoaded", function () {
    const dropdown = document.getElementById("accountNo");
    dropdown.addEventListener("change", updateInvestmentAmount);
});

function updateInvestmentAmount() {
    const dropdown = document.getElementById("accountNo");
    const amountDisplay = document.getElementById("investmentAmount");
    const selectedOption = dropdown.options[dropdown.selectedIndex];
    const amount = selectedOption.getAttribute("data-amount");
    
	console.log("Dropdown changed:", selectedOption.text, "Amount:", amount);
	
    if (amount) {
        amountDisplay.textContent = amount;
    } else {
        amountDisplay.textContent = "Select an investment";
    }
}

