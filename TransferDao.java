package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.utily.DbConnection;

public class TransferDao {

    private Connection getConnection() throws SQLException {
        DbConnection db = new DbConnection();
        return db.getconnection();
    }

    public String transferMoney(
            int userId,
            long senderAccountNumber,
            long receiverAccountNumber,
            double amount,
            String description) {

        if (userId <= 0
                || senderAccountNumber <= 0
                || receiverAccountNumber <= 0
                || senderAccountNumber == receiverAccountNumber
                || !Double.isFinite(amount)
                || amount <= 0) {
            return "FAILED";
        }

        String accountSql =
            "SELECT account_id, user_id, account_number, balance, status " +
            "FROM accounts WHERE account_number = ? FOR UPDATE";

        String updateSql =
            "UPDATE accounts SET balance = ? WHERE account_id = ?";

        String transactionSql =
            "INSERT INTO transactions " +
            "(account_id, transaction_type, amount, balance_after, " +
            "description, status) " +
            "VALUES (?, 'TRANSFER', ?, ?, ?, 'SUCCESS')";

        try (Connection con = getConnection()) {

            con.setAutoCommit(false);

            try {
                int senderId = -1;
                int senderUserId = -1;
                double senderBalance = 0;
                String senderStatus = null;

                int receiverId = -1;
                double receiverBalance = 0;
                String receiverStatus = null;

                /*
                 * Lock accounts in ascending account-number order
                 * to reduce the chance of deadlocks.
                 */
                long firstNumber = Math.min(
                    senderAccountNumber, receiverAccountNumber);
                long secondNumber = Math.max(
                    senderAccountNumber, receiverAccountNumber);

                for (long number :
                        new long[] { firstNumber, secondNumber }) {

                    try (PreparedStatement ps =
                             con.prepareStatement(accountSql)) {

                        ps.setLong(1, number);

                        try (ResultSet rs = ps.executeQuery()) {
                            if (rs.next()) {
                                long foundNumber =
                                    rs.getLong("account_number");

                                if (foundNumber == senderAccountNumber) {
                                    senderId = rs.getInt("account_id");
                                    senderUserId = rs.getInt("user_id");
                                    senderBalance = rs.getDouble("balance");
                                    senderStatus = rs.getString("status");
                                } else {
                                    receiverId = rs.getInt("account_id");
                                    receiverBalance = rs.getDouble("balance");
                                    receiverStatus = rs.getString("status");
                                }
                            }
                        }
                    }
                }

                // Confirm the sender belongs to the logged-in customer.
                if (senderId == -1 || senderUserId != userId) {
                    con.rollback();
                    return "SENDER";
                }

                if (senderStatus == null
                        || !"ACTIVE".equalsIgnoreCase(senderStatus)) {
                    con.rollback();
                    return "INACTIVE";
                }

                if (receiverId == -1) {
                    con.rollback();
                    return "RECEIVER";
                }

                if (receiverStatus == null
                        || !"ACTIVE".equalsIgnoreCase(receiverStatus)) {
                    con.rollback();
                    return "RECEIVER";
                }

                if (!Double.isFinite(senderBalance)
                        || !Double.isFinite(receiverBalance)
                        || senderBalance < amount) {
                    con.rollback();
                    return "INSUFFICIENT";
                }

                double newSenderBalance = senderBalance - amount;
                double newReceiverBalance = receiverBalance + amount;

                if (!Double.isFinite(newSenderBalance)
                        || !Double.isFinite(newReceiverBalance)) {
                    con.rollback();
                    return "FAILED";
                }

                // Update the sender's balance.
                try (PreparedStatement ps =
                         con.prepareStatement(updateSql)) {

                    ps.setDouble(1, newSenderBalance);
                    ps.setInt(2, senderId);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return "FAILED";
                    }
                }

                // Update the receiver's balance.
                try (PreparedStatement ps =
                         con.prepareStatement(updateSql)) {

                    ps.setDouble(1, newReceiverBalance);
                    ps.setInt(2, receiverId);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return "FAILED";
                    }
                }

                String safeDescription =
                    description == null ? "" : description.trim();

                // Record the sender-side transaction.
                try (PreparedStatement ps =
                         con.prepareStatement(transactionSql)) {

                    ps.setInt(1, senderId);
                    ps.setDouble(2, amount);
                    ps.setDouble(3, newSenderBalance);
                    ps.setString(4, "Transfer to account "
                            + receiverAccountNumber
                            + (safeDescription.isEmpty()
                                ? "" : " - " + safeDescription));

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return "FAILED";
                    }
                }

                // Record the receiver-side transaction.
                try (PreparedStatement ps =
                         con.prepareStatement(transactionSql)) {

                    ps.setInt(1, receiverId);
                    ps.setDouble(2, amount);
                    ps.setDouble(3, newReceiverBalance);
                    ps.setString(4, "Transfer from account "
                            + senderAccountNumber
                            + (safeDescription.isEmpty()
                                ? "" : " - " + safeDescription));

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return "FAILED";
                    }
                }

                // Commit both balances and both history records together.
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