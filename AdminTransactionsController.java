package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import com.Dao.TransactionDao;
import com.Model.Transaction;
import com.Model.User;
import com.utily.DbConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminTransactionsController")
public class AdminTransactionsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from admin transcation controler");
        System.out.println("***************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Only administrators can view all transactions.
        if (user.getRole() == null ||
            !user.getRole().equalsIgnoreCase("admin")) {

            response.sendRedirect("CustomerDashboard.jsp");
            return;
        }

        DbConnection db = new DbConnection();
        System.out.println("request from admin transaction controller");

        try (Connection con = db.getconnection()) {

            TransactionDao dao = new TransactionDao(con);

            List<Transaction> transactions = dao.getAllTransactions();

            request.setAttribute("transactions", transactions);

            request.getRequestDispatcher("/AdminTransactions.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(
                "Unable to load admin transactions.", e);
        }
    }
}