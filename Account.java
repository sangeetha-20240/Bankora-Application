package com.Model;

public class Account {

    private int accountId;
    private int userId;
    private long accountNumber;
    private String accountType;
    private double balance;
    private String status;
    private String createdAt;
    private String customername;

    public String getCustomername() {
		return customername;
	}
	public void setCustomername(String customername) {
		this.customername = customername;
	}
	public int getAccountId() { 
    	return accountId; 
    }
    public void setAccountId(int accountId) {
    	this.accountId = accountId; 
    	}

    public int getUserId() { 
    	return userId; 
    	}
    public void setUserId(int userId) {
    	this.userId = userId; 
    	}

    public long getAccountNumber() { 
    	return accountNumber; 
    	}
    public void setAccountNumber(long accountnumber) { 
    	this.accountNumber = accountnumber; 
    	}

    public String getAccountType() { 
    	return accountType; 
    	}
    public void setAccountType(String accountType) { 
    	this.accountType = accountType; 
    	}

    public double getBalance() { 
    	return balance; 
    	}
    public void setBalance(double balance) { 
    	this.balance = balance; 
    	}

    public String getStatus() { 
    	return status; 
    	}
    public void setStatus(String status) {
    	this.status = status; 
    	}

    public String getCreatedAt() { 
    	return createdAt; 
    	}
    public void setCreatedAt(String createdAt) { 
    	this.createdAt = createdAt; 
    	}
}
