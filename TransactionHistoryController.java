package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;
import java.util.Map;

import com.Dao.CustomerTransactionHistoryDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/TransactionHistoryController")
public class TransactionHistoryController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String context = request.getContextPath();

        HttpSession session = request.getSession(false);
        System.out.println("request from customer dash board");
        System.out.println("request from transaction history controller");
        System.out.println("************************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user.getUser_id() <= 0
                || user.getRole() == null
                || !"CUSTOMER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        try {
            CustomerTransactionHistoryDao dao =
                new CustomerTransactionHistoryDao();

            int userId = user.getUser_id();

            System.out.println(
                "Transaction History - Logged in User ID: " + userId);

            Map<String, Object> account =
                dao.getAccountByUserId(userId);

            request.setAttribute("account", account);

            if (account == null) {
                request.setAttribute("transactions",
                    Collections.emptyList());

                System.out.println(
                    "No account found for user ID: " + userId);

            } else {
                int accountId =
                    ((Number) account.get("account_id")).intValue();

                List<Map<String, Object>> transactions =
                    dao.getTransactionsByAccountId(accountId);

                request.setAttribute("transactions", transactions);

                System.out.println(
                    "Account ID: " + accountId
                    + ", transaction count: " + transactions.size());
            }

        } catch (SQLException e) {
            e.printStackTrace();

            request.setAttribute(
                "error",
                "Unable to load transaction history. Please try again.");

            request.setAttribute("account", null);
            request.setAttribute(
                "transactions", Collections.emptyList());
        }

        request.getRequestDispatcher(
            "/TransactionHistory.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}