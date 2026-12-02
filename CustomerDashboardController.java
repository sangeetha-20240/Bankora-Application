
package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import com.Dao.CustomerDashboardDao;
import com.Model.Account;
import com.Model.Transaction;
import com.Model.User;
import com.utily.DbConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CustomerDashboardController")
public class CustomerDashboardController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("Request from CustomerDashboardController");

        // 1. Check session
        HttpSession session = request.getSession(false);

        if (session == null) {
            System.out.println("Session is missing");

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        // 2. Read the complete User object
        Object sessionUser = session.getAttribute("user");

        if (!(sessionUser instanceof User)) {
            System.out.println("User object missing or invalid in session");

            session.invalidate();

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        User user = (User) sessionUser;

        // 3. Verify customer role
        if (user.getRole() == null
                || !"CUSTOMER".equalsIgnoreCase(
                    user.getRole().trim())) {

            System.out.println("Invalid customer role: " + user.getRole());

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Access denied. Customer account required.");
            return;
        }

        int userId = user.getUser_id();

        System.out.println("Customer login verified");
        System.out.println("Customer user ID = " + userId);
        System.out.println("Customer role = " + user.getRole());

        // 4. Load dashboard information
        DbConnection db = new DbConnection();

        try (Connection con = db.getconnection()) {

            if (con == null) {
                throw new ServletException(
                    "Database connection failed.");
            }

            CustomerDashboardDao dao =
                new CustomerDashboardDao(con);

            Account account = dao.getAccountByUserId(userId);

            List<Transaction> recentTransactions =
                dao.getRecentTransactionsByUserId(userId);

            // 5. Send data to the JSP
            request.setAttribute("account", account);
            request.setAttribute(
                "recentTransactions", recentTransactions);
            request.setAttribute("loggedUser", user);

            request.getRequestDispatcher(
                "/CustomerDashboard.jsp").forward(request, response);

        } catch (ServletException e) {
            throw e;
        } catch (Exception e) {
            e.printStackTrace();

            throw new ServletException(
                "Unable to load customer dashboard.", e);
        }
    }
}
