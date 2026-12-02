package com.controller;

import java.io.IOException;

import com.Dao.CustomerAccountDao;
import com.Model.Account;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CreateAccountController")
public class CreateAccountController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String context = request.getContextPath();

        HttpSession session = request.getSession(false);
        System.out.println("request from create account controller for the customer dash board");
        System.out.println("****************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        String message = request.getParameter("message");

        if ("created".equals(message)) {
            request.setAttribute(
                "successMessage",
                "Your bank account was created successfully."
            );
        }

        request.getRequestDispatcher("/CreateAccount.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String context = request.getContextPath();

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"CUSTOMER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        String accountType = request.getParameter("accountType");
        String depositText = request.getParameter("initialDeposit");

        System.out.println("CreateAccountController called");
        System.out.println("User ID = " + user.getUser_id());
        System.out.println("Account Type = " + accountType);
        System.out.println("Initial Deposit = " + depositText);

        // Validate account type
        if (accountType == null ||
            !(accountType.equalsIgnoreCase("SAVINGS") ||
              accountType.equalsIgnoreCase("CURRENT"))) {

            response.sendRedirect(
                context + "/CreateAccount.jsp?message=error"
            );
            return;
        }

        // Validate initial deposit
        if (depositText == null || depositText.trim().isEmpty()) {
            response.sendRedirect(
                context + "/CreateAccount.jsp?message=error"
            );
            return;
        }

        double deposit;

        try {
            deposit = Double.parseDouble(depositText.trim());

            if (!Double.isFinite(deposit) || deposit <= 0) {
                response.sendRedirect(
                    context + "/CreateAccount.jsp?message=error"
                );
                return;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                context + "/CreateAccount.jsp?message=error"
            );
            return;
        }

        // Create account model
        Account account = new Account();
        account.setUserId(user.getUser_id());

        if (accountType.equalsIgnoreCase("SAVINGS")) {
            account.setAccountType("Savings");
        } else {
            account.setAccountType("Current");
        }

        account.setBalance(deposit);

        // Save through existing DAO
        CustomerAccountDao dao = new CustomerAccountDao();

        boolean created = dao.createAccount(account);

        if (created) {
            response.sendRedirect(
                context + "/CreateAccountController?message=created"
            );
        } else {
            response.sendRedirect(
                context + "/CreateAccount.jsp?message=error"
            );
        }
    }
}