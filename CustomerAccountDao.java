package com.Dao;

import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.Model.Account;
import com.utily.DbConnection;

public class CustomerAccountDao {

    private static final SecureRandom RANDOM = new SecureRandom();

    public boolean createAccount(Account account) {

        String sql =
            "INSERT INTO accounts " +
            "(user_id, account_number, account_type, balance, status) " +
            "VALUES (?, ?, ?, ?, ?)";

        try {
            DbConnection db = new DbConnection();

            try (Connection con = db.getconnection()) {

                if (con == null) {
                    throw new SQLException("Database connection failed");
                }

                for (int attempt = 0; attempt < 5; attempt++) {

                    long accountNumber =
                        1_000_000_000L + RANDOM.nextInt(900_000_000);

                    try (PreparedStatement ps =
                             con.prepareStatement(sql)) {

                        ps.setInt(1, account.getUserId());
                        ps.setLong(2, accountNumber);
                        ps.setString(3, account.getAccountType());
                        ps.setDouble(4, account.getBalance());
                        ps.setString(5, "ACTIVE");

                        ps.executeUpdate();

                        account.setAccountNumber(accountNumber);
                        account.setStatus("ACTIVE");

                        return true;

                    } catch (SQLException e) {

                        if (e.getErrorCode() == 1062 &&
                            e.getMessage() != null &&
                            e.getMessage().toLowerCase()
                                .contains("account_number")) {
                            continue;
                        }

                        throw e;
                    }
                }
            }

        } catch (SQLException e) {
        	System.out.println("Error in AccountsDao.createAccount()");
        	System.out.println("SQL Error: " + e.getMessage());
        	e.printStackTrace();
            e.printStackTrace();
        }

        return false;
    }
}