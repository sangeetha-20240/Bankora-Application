package com.Model;

public class User {
	    private int user_id;
	    private String fullname;
	    private String email;
	    private String password;
	   
	    private String role;
	    public String accountcreated;
	    public String status;
	    
	    public String getAccountcreated() {
			return accountcreated;
		}
		public void setAccountcreated(String accountcreated) {
			this.accountcreated = accountcreated;
		}
		public String getStatus() {
			return status;
		}
		public void setStatus(String status) {
			this.status = status;
		}
		public User() {
		  
	  }
	    public User(String name,String em,String pwd,String r) {
	    	this.fullname=name;
	    	this.email=em;
	    	this.password=pwd;
	    
	    	this.role=r;
	    	
	    }
		
		public int getUser_id() {
			return user_id;
		}
		public void setUser_id(int user_id) {
			this.user_id = user_id;
		}
		public String getFullname() {
			return fullname;
		}
		public void setFullname(String fullname) {
			this.fullname = fullname;
		}
		public String getEmail() {
			return email;
		}
		public void setEmail(String email) {
			this.email = email;
		}
		public String getPassword() {
			return password;
		}
		public void setPassword(String password) {
			this.password = password;
		}
		public String getRole() {
			return role;
		}
		public void setRole(String role) {
			this.role = role;
		}
		@Override
		public String toString() {
			return "User [user_id=" + user_id + ", fullname=" + fullname + ", email=" + email + ", password=" + password
					+ ", role=" + role + ", accountcreated=" + accountcreated + ", status=" + status + "]";
		}
	
	
	    
}
