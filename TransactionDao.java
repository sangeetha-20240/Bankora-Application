package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.Model.Transaction;
import com.utily.DbConnection;

public class TransactionDao {

    private Connection con=null;
    DbConnection db=new DbConnection();

    public TransactionDao(Connection con) {
        this.con = con;
    }

    public List<Transaction> getTransactionsByAccountId(int accountId) {

        List<Transaction> list = new ArrayList<>();

        String sql =
            "SELECT transaction_id, account_id, transaction_type, " +
            "amount, balance_after, description, transaction_date, status " +
            "FROM transactions " +
            "WHERE account_id = ? " +
            "ORDER BY transaction_date DESC";

        try {
        	con=db.getconnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, accountId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Transaction t = new Transaction();

                t.setTransactionId(
                    rs.getInt("transaction_id")
                );

                t.setAccountId(
                    rs.getInt("account_id")
                );

                t.setTransactionType(
                    rs.getString("transaction_type")
                );

                t.setAmount(
                    rs.getDouble("amount")
                );

                t.setBalanceAfter(
                    rs.getDouble("balance_after")
                );

                t.setDescription(
                    rs.getString("description")
                );

                t.setTransactionDate(
                    rs.getString("transaction_date")
                );

                t.setStatus(
                    rs.getString("status")
                );

                list.add(t);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public List<Transaction> getAllTransactions() {

        List<Transaction> list = new ArrayList<>();

        String sql = "SELECT transaction_id, account_id, transaction_type, " +
                     "amount, balance_after, description, transaction_date, status " +
                     "FROM transactions " +
                     "ORDER BY transaction_date DESC";

        try {
        	con=db.getconnection();
        
        	PreparedStatement ps = con.prepareStatement(sql);
        
             ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Transaction t = new Transaction();

                t.setTransactionId(rs.getInt("transaction_id"));
                t.setAccountId(rs.getInt("account_id"));
                t.setTransactionType(rs.getString("transaction_type"));
                t.setAmount(rs.getDouble("amount"));
                t.setBalanceAfter(rs.getDouble("balance_after"));
                t.setDescription(rs.getString("description"));
                t.setTransactionDate(rs.getString("transaction_date"));
                t.setStatus(rs.getString("status"));

                list.add(t);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}