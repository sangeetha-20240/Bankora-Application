package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.utily.DbConnection;

public class CustomerTransactionHistoryDao {

    private Connection getConnection() throws SQLException {
        DbConnection db = new DbConnection();
        return db.getconnection();
    }

    public Map<String, Object> getAccountByUserId(int userId)
            throws SQLException {

        String sql =
            "SELECT account_id, account_number, balance, status " +
            "FROM accounts WHERE user_id = ? " +
            "ORDER BY account_id DESC LIMIT 1";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> account = new HashMap<>();

                    account.put("account_id", rs.getInt("account_id"));
                    account.put("account_number",
                                rs.getLong("account_number"));
                    account.put("balance", rs.getDouble("balance"));
                    account.put("status", rs.getString("status"));

                    return account;
                }
            }
        }

        return null;
    }

    public List<Map<String, Object>> getTransactionsByAccountId(
            int accountId) throws SQLException {

        List<Map<String, Object>> transactions = new ArrayList<>();

        String sql =
            "SELECT transaction_id, transaction_type, amount, " +
            "balance_after, description, transaction_date, status " +
            "FROM transactions WHERE account_id = ? " +
            "ORDER BY transaction_date DESC, transaction_id DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, accountId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> tx = new HashMap<>();

                    tx.put("transaction_id",
                           rs.getInt("transaction_id"));
                    tx.put("transaction_type",
                           rs.getString("transaction_type"));
                    tx.put("amount", rs.getDouble("amount"));
                    tx.put("balance_after",
                           rs.getDouble("balance_after"));
                    tx.put("description", rs.getString("description"));
                    tx.put("transaction_date",
                           rs.getTimestamp("transaction_date"));
                    tx.put("status", rs.getString("status"));

                    transactions.add(tx);
                }
            }
        }

        return transactions;
    }
}