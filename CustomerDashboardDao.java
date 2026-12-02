package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.Model.Account;
import com.Model.Transaction;

public class CustomerDashboardDao {

    private Connection con;

    public CustomerDashboardDao(Connection con) {
        this.con = con;
    }

    // Get the logged-in customer's account
    public Account getAccountByUserId(int userId) {

        Account account = null;

        String sql = "SELECT account_id, user_id, account_number, "
                   + "account_type, balance, status, created_at "
                   + "FROM accounts WHERE user_id = ? "
                   + "ORDER BY account_id DESC LIMIT 1";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    account = new Account();

                    account.setAccountId(rs.getInt("account_id"));
                    account.setUserId(rs.getInt("user_id"));
                    account.setAccountNumber(
                        rs.getLong("account_number"));
                    account.setAccountType(
                        rs.getString("account_type"));
                    account.setBalance(rs.getDouble("balance"));
                    account.setStatus(rs.getString("status"));
                    account.setCreatedAt(
                        rs.getString("created_at"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return account;
    }

    // Get the customer's five latest transactions
    public List<Transaction> getRecentTransactionsByUserId(int userId) {

        List<Transaction> transactions = new ArrayList<>();

        String sql =
            "SELECT t.transaction_id, t.account_id, "
          + "t.transaction_type, t.amount, t.balance_after, "
          + "t.description, t.transaction_date, t.status "
          + "FROM transactions t "
          + "INNER JOIN accounts a ON t.account_id = a.account_id "
          + "WHERE a.user_id = ? "
          + "ORDER BY t.transaction_date DESC "
          + "LIMIT 5";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Transaction transaction = new Transaction();

                    transaction.setTransactionId(
                        rs.getInt("transaction_id"));

                    transaction.setAccountId(
                        rs.getInt("account_id"));

                    transaction.setTransactionType(
                        rs.getString("transaction_type"));

                    transaction.setAmount(
                        rs.getDouble("amount"));

                    transaction.setBalanceAfter(
                        rs.getDouble("balance_after"));

                    transaction.setDescription(
                        rs.getString("description"));

                    transaction.setTransactionDate(
                        rs.getString("transaction_date"));

                    transaction.setStatus(
                        rs.getString("status"));

                    transactions.add(transaction);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return transactions;
    }
}



