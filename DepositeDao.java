
package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.utily.DbConnection;

public class DepositeDao {

    // Step 1: Get database connection
    public Connection getConnection() throws SQLException {
        DbConnection db = new DbConnection();
        return db.getconnection();
    }

    // Step 2: Get account ID using user ID and account number
    public int getAccountId(int userId, long accountNumber)
            throws SQLException {

        String sql = "SELECT account_id FROM accounts "
                   + "WHERE user_id = ? AND account_number = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setLong(2, accountNumber);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("account_id");
                }
            }
        }

        return -1;
    }

    // Step 3: Get current account balance
    public double getBalance(int accountId) throws SQLException {

        String sql = "SELECT balance FROM accounts WHERE account_id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, accountId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("balance");
                }
            }
        }

        return -1;
    }

    // Step 4: Update account balance
    public boolean updateBalance(int accountId, double newBalance)
            throws SQLException {

        String sql = "UPDATE accounts SET balance = ? "
                   + "WHERE account_id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setDouble(1, newBalance);
            ps.setInt(2, accountId);

            return ps.executeUpdate() == 1;
        }
    }

    // Step 5: Insert deposit transaction history
    public boolean insertTransaction(int accountId, double amount,
                                     double newBalance, String description)
            throws SQLException {

        String sql = "INSERT INTO transactions "
                   + "(account_id, transaction_type, amount, "
                   + "balance_after, description, status) "
                   + "VALUES (?, 'DEPOSIT', ?, ?, ?, 'SUCCESS')";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, accountId);
            ps.setDouble(2, amount);
            ps.setDouble(3, newBalance);
            ps.setString(4, description == null ? "" : description);

            return ps.executeUpdate() == 1;
        }
    }

    // Step 6: Main deposit method
    public boolean depositMoney(int userId, long accountNumber,
                                double amount, String description) {

        if (userId <= 0 || accountNumber <= 0
                || !Double.isFinite(amount) || amount <= 0) {
            return false;
        }

        String accountSql = "SELECT account_id, balance FROM accounts "
                          + "WHERE user_id = ? AND account_number = ? "
                          + "FOR UPDATE";

        String updateSql = "UPDATE accounts SET balance = ? "
                         + "WHERE account_id = ? AND user_id = ?";

        String transactionSql = "INSERT INTO transactions "
                              + "(account_id, transaction_type, amount, "
                              + "balance_after, description, status) "
                              + "VALUES (?, 'DEPOSIT', ?, ?, ?, 'SUCCESS')";

        try (Connection con = getConnection()) {

            con.setAutoCommit(false);

            try {
                int accountId;
                double oldBalance;

                // A. Find and lock the account
                try (PreparedStatement ps =
                         con.prepareStatement(accountSql)) {

                    ps.setInt(1, userId);
                    ps.setLong(2, accountNumber);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            con.rollback();
                            return false;
                        }

                        accountId = rs.getInt("account_id");
                        oldBalance = rs.getDouble("balance");
                    }
                }

                // B. Calculate the new balance
                double newBalance = oldBalance + amount;

                if (!Double.isFinite(newBalance)) {
                    con.rollback();
                    return false;
                }

                // C. Update the account balance
                try (PreparedStatement ps =
                         con.prepareStatement(updateSql)) {

                    ps.setDouble(1, newBalance);
                    ps.setInt(2, accountId);
                    ps.setInt(3, userId);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return false;
                    }
                }

                // D. Insert the transaction
                try (PreparedStatement ps =
                         con.prepareStatement(transactionSql)) {

                    ps.setInt(1, accountId);
                    ps.setDouble(2, amount);
                    ps.setDouble(3, newBalance);
                    ps.setString(4,
                            description == null ? "" : description);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return false;
                    }
                }

                // E. Commit both database changes
                con.commit();
                return true;

            } catch (SQLException | RuntimeException e) {
                con.rollback();
                throw e;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
