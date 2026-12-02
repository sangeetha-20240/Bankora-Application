package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.Model.User;
import com.utily.DbConnection;

public class AdminProfileDao{
	

public User getAdminProfileById(int userId) {
	Connection con=null;
	DbConnection db=new DbConnection();
	

    User admin = null;

    String sql = "SELECT user_id, fullname, email, role "
               + "FROM users WHERE user_id = ?";

    try {
    	
    	
    	con=db.getconnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, userId);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                admin = new User();

                admin.setUser_id(rs.getInt("user_id"));
                admin.setFullname(rs.getString("fullname"));
                admin.setEmail(rs.getString("email"));
                admin.setRole(rs.getString("role"));
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return admin;
}
}