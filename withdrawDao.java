
package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.utily.DbConnection;

public class withdrawDao {

    private Connection getConnection() throws SQLException {
    	Connection con=null;
        DbConnection db = new DbConnection();
        return db.getconnection();
    }

    /*
     * Possible return values:
     * SUCCESS
     * INVALID_ACCOUNT
     * INSUFFICIENT
     * FAILED
     */
    public String withdrawMoney(int userId, long accountNumber,
                                double amount, String description) {

        if (userId <= 0 || accountNumber <= 0
                || !Double.isFinite(amount) || amount <= 0) {
            return "FAILED";
        }

        String accountSql =
            "SELECT account_id, balance FROM accounts " +
            "WHERE user_id = ? AND account_number = ? FOR UPDATE";

        String updateSql =
            "UPDATE accounts SET balance = ? " +
            "WHERE account_id = ? AND user_id = ?";

        String transactionSql =
            "INSERT INTO transactions " +
            "(account_id, transaction_type, amount, balance_after, " +
            "description, status) " +
            "VALUES (?, 'WITHDRAW', ?, ?, ?, 'SUCCESS')";

        try (Connection con = getConnection()) {

            con.setAutoCommit(false);

            try {
                int accountId;
                double oldBalance;

                // Step 1: Find and lock the customer's account.
                try (PreparedStatement ps =
                         con.prepareStatement(accountSql)) {

                    ps.setInt(1, userId);
                    ps.setLong(2, accountNumber);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            con.rollback();
                            return "INVALID_ACCOUNT";
                        }

                        accountId = rs.getInt("account_id");
                        oldBalance = rs.getDouble("balance");
                    }
                }

                // Step 2: Check the available balance.
                if (!Double.isFinite(oldBalance) || oldBalance < amount) {
                    con.rollback();
                    return "INSUFFICIENT";
                }

                // Step 3: Calculate the new balance.
                double newBalance = oldBalance - amount;

                // Step 4: Update the account balance.
                try (PreparedStatement ps =
                         con.prepareStatement(updateSql)) {

                    ps.setDouble(1, newBalance);
                    ps.setInt(2, accountId);
                    ps.setInt(3, userId);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return "FAILED";
                    }
                }

                // Step 5: Save the withdrawal in transaction history.
                try (PreparedStatement ps =
                         con.prepareStatement(transactionSql)) {

                    ps.setInt(1, accountId);
                    ps.setDouble(2, amount);
                    ps.setDouble(3, newBalance);
                    ps.setString(4,
                        description == null ? "" : description);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return "FAILED";
                    }
                }

                // Step 6: Commit both changes together.
                con.commit();
                return "SUCCESS";

            } catch (SQLException | RuntimeException e) {
                try {
                    con.rollback();
                } catch (SQLException rollbackError) {
                    e.addSuppressed(rollbackError);
                }

                e.printStackTrace();
                return "FAILED";
            } finally {
                try {
                    con.setAutoCommit(true);
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return "FAILED";
        }
    }
}
