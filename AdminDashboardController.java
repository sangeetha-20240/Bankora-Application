
package com.controller;

import java.io.IOException;

import com.Dao.UserDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminDashboardController")
public class AdminDashboardController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from admin dash board controller ");
        System.out.println("***************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user.getRole() == null ||
            !user.getRole().equalsIgnoreCase("admin")) {

            response.sendRedirect(
                request.getContextPath() + "/CustomerDashboard.jsp");
            return;
        }

        try {
            UserDao dao = new UserDao();

            int totalCustomers = dao.getTotalCustomers();
            int totalAccounts = dao.getTotalAccounts();
            int activeAccounts = dao.getActiveAccounts();
            int todaysTransactions = dao.getTodaysTransactions();

            request.setAttribute("totalCustomers", totalCustomers);
            request.setAttribute("totalAccounts", totalAccounts);
            request.setAttribute("activeAccounts", activeAccounts);
            request.setAttribute("todaysTransactions", todaysTransactions);
            
            System.out.println("===== ADMIN DASHBOARD DEBUG =====");
            System.out.println("Total Customers = " + totalCustomers);
            System.out.println("Total Accounts = " + totalAccounts);
            System.out.println("Active Accounts = " + activeAccounts);
            System.out.println("Today's Transactions = " + todaysTransactions);

            request.getRequestDispatcher("/AdminDashboard.jsp")
                   .forward(request, response);
           

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load Admin Dashboard statistics.", e);
        }
    }
}
