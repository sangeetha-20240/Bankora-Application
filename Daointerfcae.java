package com.Dao;

import java.util.List;

import com.Model.Account;
import com.Model.CustomerProfile;
import com.Model.User;

public interface Daointerfcae {
	public String register(User u);
	public User loginuser(String email,String password);
	public CustomerProfile getProfileByUserId(int user_id);
	public String saveOrUpdateProfile(CustomerProfile p);
	public String saveProfile(CustomerProfile profile);
	public String createAccount(Account account);
	public Account getAccountByUserId(int userId);
	public int getTotalCustomers();
	public int getTotalAccounts();
	public int getActiveAccounts();
	public int getTodaysTransactions();
	public List<User> getAllCustomers();
	public List<Account> getAllAccounts();
	
}
