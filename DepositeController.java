
package com.controller;

import java.io.IOException;

import com.Dao.DepositeDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DepositeController")
public class DepositeController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Open the deposit page
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from customer side");
        System.out.println("request from thedeposite ccontroller");
        System.out.println("*********************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }

        response.sendRedirect(
            request.getContextPath() + "/Deposite.jsp"
        );
    }

    // Process the deposit form
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String context = request.getContextPath();

        // 1. Check the login session
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // 2. Check customer role
        if (user.getRole() == null
                || !"CUSTOMER".equalsIgnoreCase(user.getRole())) {

            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        // 3. Read values from Deposite.jsp
        String accountNumberText =
                request.getParameter("accountNumber");

        String amountText =
                request.getParameter("amount");

        String description =
                request.getParameter("description");

        // 4. Check required fields
        if (accountNumberText == null
                || accountNumberText.trim().isEmpty()
                || amountText == null
                || amountText.trim().isEmpty()) {

            response.sendRedirect(
                context + "/Deposite.jsp?error=missing"
            );
            return;
        }

        try {
            // 5. Convert input values
            long accountNumber =
                    Long.parseLong(accountNumberText.trim());

            double amount =
                    Double.parseDouble(amountText.trim());

            // 6. Validate account number and amount
            if (accountNumber <= 0
                    || !Double.isFinite(amount)
                    || amount <= 0) {

                response.sendRedirect(
                    context + "/Deposite.jsp?error=invalid"
                );
                return;
            }

            // 7. Validate description
            if (description == null) {
                description = "";
            }

            description = description.trim();

            if (description.length() > 200) {
                description = description.substring(0, 200);
            }

            // 8. Call the DAO
            DepositeDao dao = new DepositeDao();

            boolean success = dao.depositMoney(
                user.getUser_id(),
                accountNumber,
                amount,
                description
            );

            // 9. Redirect based on the result
            if (success) {
                response.sendRedirect(
                    context + "/Deposite.jsp?success=success"
                );
            } else {
                response.sendRedirect(
                    context + "/Deposite.jsp?error=invalidaccount"
                );
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                context + "/Deposite.jsp?error=invalid"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                context + "/Deposite.jsp?error=failed"
            );
        }
    }
}
