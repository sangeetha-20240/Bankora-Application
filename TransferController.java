package com.controller;

import java.io.IOException;

import com.Dao.TransferDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/TransferController")
public class TransferController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from customer dash board side");
        System.out.println("request from the transfer controller");
        System.out.println("*********************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        response.sendRedirect(
            request.getContextPath() + "/Transfer.jsp");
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

        String senderText =
            request.getParameter("senderAccountNumber");

        String receiverText =
            request.getParameter("receiverAccountNumber");

        String amountText = request.getParameter("amount");

        String description = request.getParameter("description");

        if (senderText == null || senderText.trim().isEmpty()
                || receiverText == null || receiverText.trim().isEmpty()
                || amountText == null || amountText.trim().isEmpty()) {

            response.sendRedirect(
                context + "/Transfer.jsp?error=missing");
            return;
        }

        try {
            long senderAccountNumber =
                Long.parseLong(senderText.trim());

            long receiverAccountNumber =
                Long.parseLong(receiverText.trim());

            double amount =
                Double.parseDouble(amountText.trim());

            if (senderAccountNumber <= 0
                    || receiverAccountNumber <= 0
                    || senderAccountNumber == receiverAccountNumber
                    || !Double.isFinite(amount)
                    || amount <= 0) {

                response.sendRedirect(
                    context + "/Transfer.jsp?error=invalid");
                return;
            }

            if (description == null) {
                description = "";
            }

            description = description.trim();

            if (description.length() > 200) {
                description = description.substring(0, 200);
            }

            TransferDao dao = new TransferDao();

            String result = dao.transferMoney(
                user.getUser_id(),
                senderAccountNumber,
                receiverAccountNumber,
                amount,
                description
            );

            switch (result) {
                case "SUCCESS":
                    response.sendRedirect(
                        context + "/Transfer.jsp?success=success");
                    break;

                case "SENDER":
                    response.sendRedirect(
                        context + "/Transfer.jsp?error=sender");
                    break;

                case "RECEIVER":
                    response.sendRedirect(
                        context + "/Transfer.jsp?error=receiver");
                    break;

                case "INSUFFICIENT":
                    response.sendRedirect(
                        context + "/Transfer.jsp?error=insufficient");
                    break;

                case "INACTIVE":
                    response.sendRedirect(
                        context + "/Transfer.jsp?error=inactive");
                    break;

                default:
                    response.sendRedirect(
                        context + "/Transfer.jsp?error=failed");
                    break;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                context + "/Transfer.jsp?error=invalid");
        }
    }
}