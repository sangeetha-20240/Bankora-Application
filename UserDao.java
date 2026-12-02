package com.Dao;

import java.sql.Connection;


import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.Model.Account;
import com.Model.CustomerProfile;
import com.Model.User;
import com.utily.DbConnection;

public class UserDao implements Daointerfcae{
	Connection con=null;
	DbConnection db=new DbConnection();
	User u=new User();
	String status="fail";
	@Override
	public String register(User u) {
		try {
			con=db.getconnection();
			PreparedStatement ps=con.prepareStatement("insert into users(fullname,email,password,role) values(?,?,?,?) ");
			ps.setString(1, u.getFullname());
			ps.setString(2, u.getEmail());
			ps.setString(3, u.getPassword());
			ps.setString(4, u.getRole());
			  System.out.println("DAO Email = " + u.getEmail());
			int n=ps.executeUpdate();
			if(n>0) {
				status="success";
			}
		}catch(Exception e) {
			System.out.println(e);
		}
		return status;
	}
	@Override
	public User loginuser(String email, String password) {

	    User user = null;

	    String sql = "SELECT user_id, fullname, email, password, role " +
	                 "FROM users WHERE email = ? AND password = ?";

	    try (Connection con = db.getconnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, email.trim());
	        ps.setString(2, password);

	        try (ResultSet rs = ps.executeQuery()) {

	            if (rs.next()) {
	                user = new User();

	                user.setUser_id(rs.getInt("user_id"));
	                user.setFullname(rs.getString("fullname"));
	                user.setEmail(rs.getString("email"));
	                user.setPassword(rs.getString("password"));
	                user.setRole(rs.getString("role"));

	                System.out.println("DAO User ID = " + user.getUser_id());
	                System.out.println("DAO Fullname = " + user.getFullname());
	                System.out.println("DAO Email = " + user.getEmail());
	                System.out.println("DAO Role = " + user.getRole());
	            } else {
	                System.out.println("No user found for email: " + email);
	            }

	        }

	    } catch (Exception e) {
	        System.out.println("Error in loginuser()");
	        e.printStackTrace();
	    }

	    return user;
	}
	@Override
	
	public CustomerProfile getProfileByUserId(int user_id) {

		 CustomerProfile p = null;

		    String sql =
		    	    "SELECT u.user_id, u.fullname, u.email, u.role, " +
		    	    	    "p.profile_id, p.mobile, p.date_of_birth, p.gender, " +
		    	    	    "p.address, p.city, p.state, p.pincode " +
		    	    	    "FROM users u " +
		    	    	    "LEFT JOIN customer_profile p ON u.user_id = p.user_id " +
		    	    	    "WHERE u.user_id = ?";

		    try {

		        con = db.getconnection();

		        PreparedStatement ps = con.prepareStatement(sql);

		        ps.setInt(1, user_id);

		        ResultSet rs = ps.executeQuery();

		        if (rs.next()) {

		            p = new CustomerProfile();

		            // USER TABLE DATA
		            p.setUserId(rs.getInt("user_id"));
		            p.setFullname(rs.getString("fullname"));
		            p.setEmail(rs.getString("email"));
		            p.setRole(rs.getString("role"));
		            

		            // CUSTOMER PROFILE DATA
		            p.setProfileId(rs.getInt("profile_id"));
		            p.setMobile(rs.getString("mobile"));
		            p.setDateOfBirth(rs.getString("date_of_birth"));
		            p.setGender(rs.getString("gender"));
		            p.setAddress(rs.getString("address"));
		            p.setCity(rs.getString("city"));
		            p.setState(rs.getString("state"));
		            p.setPincode(rs.getString("pincode"));
		        }

		    } catch (Exception e) {

		        System.out.println("ERROR IN getProfileByUserId()");
		        e.printStackTrace();

		    }

		    return p;
		}
	@Override
	public String saveOrUpdateProfile(CustomerProfile p) {
		
		String status = "failed";

	    try {

	        con = db.getconnection();

	        String checkSql =
	                "SELECT profile_id FROM customer_profile WHERE user_id=?";

	        PreparedStatement checkPs =
	                con.prepareStatement(checkSql);

	        checkPs.setInt(1, p.getUserId());

	        ResultSet rs = checkPs.executeQuery();

	        if (rs.next()) {

	            // PROFILE EXISTS
	            // UPDATE PROFILE

	            String updateSql =
	                    "UPDATE customer_profile SET " +
	                    "mobile=?, " +
	                    "date_of_birth=?, " +
	                    "gender=?, " +
	                    "address=?, " +
	                    "city=?, " +
	                    "state=?, " +
	                    "pincode=? " +
	                    "WHERE user_id=?";

	            PreparedStatement ps =
	                    con.prepareStatement(updateSql);

	            ps.setString(1, p.getMobile());
	            ps.setString(2, p.getDateOfBirth());
	            ps.setString(3, p.getGender());
	            ps.setString(4, p.getAddress());
	            ps.setString(5, p.getCity());
	            ps.setString(6, p.getState());
	            ps.setString(7, p.getPincode());
	            ps.setInt(8, p.getUserId());

	            int n = ps.executeUpdate();

	            if (n > 0) {
	                status = "success";
	            }

	            ps.close();

	        } else {

	            // PROFILE DOES NOT EXIST
	            // INSERT PROFILE

	            String insertSql =
	                    "INSERT INTO customer_profile " +
	                    "(user_id, mobile, date_of_birth, gender, " +
	                    "address, city, state, pincode) " +
	                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	            PreparedStatement ps =
	                    con.prepareStatement(insertSql);

	            ps.setInt(1, p.getUserId());
	            ps.setString(2, p.getMobile());
	            ps.setString(3, p.getDateOfBirth());
	            ps.setString(4, p.getGender());
	            ps.setString(5, p.getAddress());
	            ps.setString(6, p.getCity());
	            ps.setString(7, p.getState());
	            ps.setString(8, p.getPincode());

	            int n = ps.executeUpdate();

	            if (n > 0) {
	                status = "success";
	            }

	            ps.close();
	        }

	        rs.close();
	        checkPs.close();

	    } catch (Exception e) {

	        System.out.println("ERROR IN saveOrUpdateProfile()");
	        e.printStackTrace();

	    }

	    return status;
	}


	@Override
	public Account getAccountByUserId(int userId) {

	    Account account = null;

	   

	    try {
	        con = db.getconnection();

	        String sql = "SELECT account_id, user_id, account_number, "
	                   + "account_type, balance, status, created_at "
	                   + "FROM accounts WHERE user_id = ?";

	        System.out.println("ACCOUNT SQL = " + sql);
	        System.out.println("USER ID = " + userId);

	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, userId);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {

	            account = new Account();

	            account.setAccountId(rs.getInt("account_id"));
	            account.setUserId(rs.getInt("user_id"));
	            account.setAccountNumber(rs.getLong("account_number"));
	            account.setAccountType(rs.getString("account_type"));
	            account.setBalance(rs.getDouble("balance"));
	            account.setStatus(rs.getString("status"));
	            account.setCreatedAt(rs.getString("created_at"));
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return account;
	}
	private Account map(ResultSet rs) throws Exception {

	    Account a = new Account();

	    a.setAccountId(rs.getInt("account_id"));
	    a.setUserId(rs.getInt("user_id"));
	    a.setAccountNumber(rs.getLong("account_number"));
	    a.setAccountType(rs.getString("account_type"));
	    a.setBalance(rs.getDouble("balance"));
	    a.setStatus(rs.getString("status"));
	    a.setCreatedAt(rs.getString("created_at"));

	    return a;
	}
	@Override
	public String createAccount(Account account) {
		  try {
			  con=db.getconnection();
	            String sql =
	                "INSERT INTO accounts (user_id,account_number,account_type,balance) values(?,?,?,?)"; 
	                

	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setInt(1, account.getUserId());
	            ps.setLong(2, account.getAccountNumber());
	            ps.setString(3, account.getAccountType());
	            ps.setDouble(4, account.getBalance());

	            int n= ps.executeUpdate();

	            if (n > 0) {
	                status = "success";
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return status;
	    }
	@Override
	public String saveProfile(CustomerProfile profile) {
		String status = "failed";

	    try {

	        con = db.getconnection();

	        String sql =
	            "INSERT INTO customer_profile " +
	            "(user_id, mobile, date_of_birth, gender, address, city, state, pincode) " +
	            "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	        PreparedStatement ps = con.prepareStatement(sql);

	        ps.setInt(1, profile.getUserId());
	        ps.setString(2, profile.getMobile());
	        ps.setString(3, profile.getDateOfBirth());
	        ps.setString(4, profile.getGender());
	        ps.setString(5, profile.getAddress());
	        ps.setString(6, profile.getCity());
	        ps.setString(7, profile.getState());
	        ps.setString(8, profile.getPincode());

	        int n = ps.executeUpdate();

	        if (n > 0) {
	            status = "success";
	        }

	    } catch (Exception e) {

	        e.printStackTrace();

	    }

	    return status;
	}
	
	// ==========================================
	// ADMIN DASHBOARD - TOTAL CUSTOMERS
	// ==========================================

	public int getTotalCustomers() {

	    int count = 0;

	    try {

	        con = db.getconnection();

	        String sql =
	            "SELECT COUNT(*) FROM users WHERE role='CUSTOMER'";

	        PreparedStatement ps =
	            con.prepareStatement(sql);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return count;
	}


	// ==========================================
	// ADMIN DASHBOARD - TOTAL ACCOUNTS
	// ==========================================

	public int getTotalAccounts() {

	    int count = 0;

	    try {

	        con = db.getconnection();

	        String sql =
	            "SELECT COUNT(*) FROM accounts";

	        PreparedStatement ps =
	            con.prepareStatement(sql);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return count;
	}


	// ==========================================
	// ADMIN DASHBOARD - ACTIVE ACCOUNTS
	// ==========================================

	public int getActiveAccounts() {

	    int count = 0;

	    try {

	        con = db.getconnection();

	        String sql =
	            "SELECT COUNT(*) FROM accounts WHERE status='ACTIVE'";

	        PreparedStatement ps =
	            con.prepareStatement(sql);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return count;
	}


	// ==========================================
	// ADMIN DASHBOARD - TODAY'S TRANSACTIONS
	// ==========================================

	public int getTodaysTransactions() {

	    int count = 0;

	    try {

	        con = db.getconnection();

	        String sql =
	            "SELECT COUNT(*) FROM transactions " +
	            "WHERE DATE(transaction_date) = CURDATE()";

	        PreparedStatement ps =
	            con.prepareStatement(sql);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return count;
	}
	@Override
	// ==========================================
	// GET ALL CUSTOMERS FOR ADMIN
	// ==========================================

	public List<User> getAllCustomers() {

	    List<User> customers =
	            new ArrayList<>();
	    
	    try {

	        con = db.getconnection();

	        System.out.println("Database connected successfully");

	        String sql =
	                "SELECT user_id, fullname, email, role " +
	                "FROM users " +
	                "WHERE role = 'CUSTOMER' " +
	                "ORDER BY user_id DESC";

	        System.out.println("Customer SQL = " + sql);

	        PreparedStatement ps = con.prepareStatement(sql);

	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {

	            User user = new User();

	            user.setUser_id(rs.getInt("user_id"));

	            user.setFullname(
	                    rs.getString("fullname")
	            );

	            user.setEmail(
	                    rs.getString("email")
	            );

	            user.setRole(
	                    rs.getString("role")
	            );

	            customers.add(user);
	        }

	        rs.close();
	        ps.close();

	        System.out.println(
	                "Customers fetched = " + customers.size()
	        );

	    } catch (Exception e) {

	        System.out.println(
	                "Error while getting customers"
	        );

	        e.printStackTrace();
	    }

	    return customers;
	}
	@Override
	public List<Account> getAllAccounts() {
		

		    List<Account> accounts = new ArrayList<>();
		    Connection con=null;
		    DbConnection db=new DbConnection();

		    String sql = "SELECT a.account_id, a.user_id, u.fullname, " +
		                 "a.account_number, a.account_type, a.balance, " +
		                 "a.status, a.created_at " +
		                 "FROM accounts a " +
		                 "INNER JOIN users u ON a.user_id = u.user_id " +
		                 "ORDER BY a.account_id DESC";

		    try {
		       con=db.getconnection();

		        PreparedStatement ps = con.prepareStatement(sql);
		        ResultSet rs = ps.executeQuery();

		        while (rs.next()) {
		            Account account = new Account();

		            account.setAccountId(rs.getInt("account_id"));
		            account.setUserId(rs.getInt("user_id"));
		            account.setAccountNumber(rs.getLong("account_number"));
		            account.setAccountType(rs.getString("account_type"));
		            account.setBalance(rs.getDouble("balance"));
		            account.setStatus(rs.getString("status"));
		            account.setCreatedAt(rs.getString("created_at"));

		            accounts.add(account);
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return accounts;

		
	}
	
}


