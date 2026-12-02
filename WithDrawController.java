
package com.controller;

import java.io.IOException;

import com.Dao.withdrawDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/WithDrawController")
public class WithDrawController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from the customer dash board side");
        System.out.println("request from the with draw controller");
        System.out.println("***************************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        response.sendRedirect(
            request.getContextPath() + "/Withdraw.jsp");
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

        if (user.getRole() == null
                || !"CUSTOMER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        String accountNumberText =
            request.getParameter("accountNumber");

        String amountText = request.getParameter("amount");

        String description = request.getParameter("description");

        if (accountNumberText == null
                || accountNumberText.trim().isEmpty()
                || amountText == null
                || amountText.trim().isEmpty()) {

            response.sendRedirect(
                context + "/Withdraw.jsp?error=missing");
            return;
        }

        try {
            long accountNumber =
                Long.parseLong(accountNumberText.trim());

            double amount =
                Double.parseDouble(amountText.trim());

            if (accountNumber <= 0
                    || !Double.isFinite(amount)
                    || amount <= 0) {

                response.sendRedirect(
                    context + "/Withdraw.jsp?error=invalid");
                return;
            }

            if (description == null) {
                description = "";
            }

            description = description.trim();

            if (description.length() > 200) {
                description = description.substring(0, 200);
            }

            withdrawDao dao = new withdrawDao();

            String result = dao.withdrawMoney(
                user.getUser_id(),
                accountNumber,
                amount,
                description
            );

            switch (result) {
                case "SUCCESS":
                    response.sendRedirect(
                        context + "/Withdraw.jsp?success=success");
                    break;

                case "INVALID_ACCOUNT":
                    response.sendRedirect(
                        context + "/Withdraw.jsp?error=invalidaccount");
                    break;

                case "INSUFFICIENT":
                    response.sendRedirect(
                        context + "/Withdraw.jsp?error=insufficient");
                    break;

                default:
                    response.sendRedirect(
                        context + "/Withdraw.jsp?error=failed");
                    break;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                context + "/Withdraw.jsp?error=invalid");
        }
    }
}