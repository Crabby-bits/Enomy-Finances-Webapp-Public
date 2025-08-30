package com.models;

import java.math.BigDecimal;

public class Investment {
    // Database columns
    private int investmentId;
    private int accountId;
    private String investmentType;
    private double returnRate; // For example, 0.02 for 2% annual return
    private BigDecimal amountInvested;
    
    // Computed fields for predicted returns
    private double grossProfit1Y;
    private double tax1Y;
    private double netProfit1Y;
    private double fees1Y;
    
    private double grossProfit5Y;
    private double tax5Y;
    private double netProfit5Y;
    private double fees5Y;
    
    private double grossProfit10Y;
    private double tax10Y;
    private double netProfit10Y;
    private double fees10Y;
    
    // No-argument constructor
    public Investment() {
    }
    
    // Getters and Setters

    public int getInvestmentId() {
        return investmentId;
    }

    public void setInvestmentId(int investmentId) {
        this.investmentId = investmentId;
    }

    public int getAccountId() {
        return accountId;
    }

    public void setAccountId(int accountId) {
        this.accountId = accountId;
    }

    public String getInvestmentType() {
        return investmentType;
    }

    public void setInvestmentType(String investmentType) {
        this.investmentType = investmentType;
    }

    public double getReturnRate() {
        return returnRate;
    }

    public void setReturnRate(double returnRate) {
        this.returnRate = returnRate;
    }

    public BigDecimal getAmountInvested() {
        return amountInvested;
    }

    public void setAmountInvested(BigDecimal amountInvested) {
        this.amountInvested = amountInvested;
    }

    public double getGrossProfit1Y() {
        return grossProfit1Y;
    }

    public void setGrossProfit1Y(double grossProfit1Y) {
        this.grossProfit1Y = grossProfit1Y;
    }

    public double getTax1Y() {
        return tax1Y;
    }

    public void setTax1Y(double tax1Y) {
        this.tax1Y = tax1Y;
    }

    public double getNetProfit1Y() {
        return netProfit1Y;
    }

    public void setNetProfit1Y(double netProfit1Y) {
        this.netProfit1Y = netProfit1Y;
    }
    
    public double getFees1Y() {
    	return fees1Y;
    }
    
    public void setFees1Y(double fees1Y) {
    	this.fees1Y = fees1Y;
    }

    public double getGrossProfit5Y() {
        return grossProfit5Y;
    }

    public void setGrossProfit5Y(double grossProfit5Y) {
        this.grossProfit5Y = grossProfit5Y;
    }

    public double getTax5Y() {
        return tax5Y;
    }

    public void setTax5Y(double tax5Y) {
        this.tax5Y = tax5Y;
    }

    public double getNetProfit5Y() {
        return netProfit5Y;
    }

    public void setNetProfit5Y(double netProfit5Y) {
        this.netProfit5Y = netProfit5Y;
    }
    
    public double getFees5Y() {
    	return fees5Y;
    }
    
    public void setFees5Y(double fees5Y) {
    	this.fees5Y = fees5Y;
    }

    public double getGrossProfit10Y() {
        return grossProfit10Y;
    }

    public void setGrossProfit10Y(double grossProfit10Y) {
        this.grossProfit10Y = grossProfit10Y;
    }

    public double getTax10Y() {
        return tax10Y;
    }

    public void setTax10Y(double tax10Y) {
        this.tax10Y = tax10Y;
    }

    public double getNetProfit10Y() {
        return netProfit10Y;
    }

    public void setNetProfit10Y(double netProfit10Y) {
        this.netProfit10Y = netProfit10Y;
    }
    
    public double getFees10Y() {
    	return fees10Y;
    }
    
    public void setFees10Y(double fees10Y) {
    	this.fees10Y = fees10Y;
    }
}