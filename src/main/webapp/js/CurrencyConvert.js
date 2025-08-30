document.addEventListener("DOMContentLoaded", function () {
    const amountInput = document.getElementById("amountInput");
    const fromCurrency = document.getElementById("fromCurrency");
    const toCurrency = document.getElementById("toCurrency");
    const convertedAmount = document.getElementById("convertedAmount");
    const conversionFeeDisplay = document.getElementById("conversionFee");
    const actualFundsDisplay = document.getElementById("actualFunds");

    // Example exchange rates (Replace with an API call if needed)
    const exchangeRates = {
        "USD": { "GBP": 0.79, "EUR": 0.92, "BRL": 4.93, "JPY": 150.5, "TRY": 32.5, "USD": 1 },
        "GBP": { "USD": 1.27, "EUR": 1.17, "BRL": 6.25, "JPY": 190.4, "TRY": 40.8, "GBP": 1 },
        "EUR": { "USD": 1.08, "GBP": 0.85, "BRL": 5.32, "JPY": 165.2, "TRY": 35.2, "EUR": 1 },
        "BRL": { "USD": 0.20, "GBP": 0.16, "EUR": 0.19, "JPY": 30.5, "TRY": 6.8, "BRL": 1 },
        "JPY": { "USD": 0.0067, "GBP": 0.0052, "EUR": 0.0061, "BRL": 0.032, "TRY": 0.22, "JPY": 1 },
        "TRY": { "USD": 0.031, "GBP": 0.024, "EUR": 0.028, "BRL": 1.22, "JPY": 4.56, "TRY": 1 }
    };

    function getFeePercentage(amount) {
        if (amount > 2500) return 1.5; // 1.5%
        if (amount > 1500) return 2.0;  // 2.0%
        if (amount > 500) return 2.7;  // 2.7%
        return 3.5; // 3.5%
    }

    function convertCurrency() {
        let amount = parseFloat(amountInput.value);
        if (isNaN(amount) || amount <= 0) {
            convertedAmount.value = "";
            conversionFeeDisplay.textContent = "0.00 (0%)";
            actualFundsDisplay.textContent = "0.00";
            return;
        }

        let from = fromCurrency.value;
        let to = toCurrency.value;

        if (from === to) {
            convertedAmount.value = amount.toFixed(2);
            conversionFeeDisplay.textContent = "0.00 (0%)";
            actualFundsDisplay.textContent = amount.toFixed(2);
            return;
        }

        let rate = exchangeRates[from][to];
        let convertedValue = amount * rate; // Convert amount
        let feePercentage = getFeePercentage(amount);
        let conversionFee = (convertedValue * feePercentage) / 100; // Apply fee percentage correctly
        let actualConvertedValue = convertedValue - conversionFee; // Deduct fee from converted amount

        convertedAmount.value = convertedValue.toFixed(2);
        conversionFeeDisplay.textContent = `${conversionFee.toFixed(2)} (${feePercentage}%)`;
        actualFundsDisplay.textContent = actualConvertedValue.toFixed(2);
    }

    // Automatically convert on input change
    amountInput.addEventListener("input", convertCurrency);
    fromCurrency.addEventListener("change", convertCurrency);
    toCurrency.addEventListener("change", convertCurrency);
});
