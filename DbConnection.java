package com.utily;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {
	public Connection getconnection() {
		
	
	 Connection con = null;

     try {

         Class.forName("com.mysql.cj.jdbc.Driver");

         con = DriverManager.getConnection(
             "jdbc:mysql://localhost:3306/bankingsystem",
             "root",
             "root"
         );

         System.out.println("Database connected successfully");

     } catch (Exception e) {
         System.out.println(e);
     }
     return con;
	}
}

