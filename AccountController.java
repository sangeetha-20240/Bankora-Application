package com.controller;
import java.io.IOException;

import com.Dao.UserDao;
import com.Model.Account;
import com.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AccountController")
public class AccountController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from account controller");

        // No session
        if (session == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        // Get logged-in user
        User user = (User) session.getAttribute("user");

        // User not found in session
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        // Get user ID
        int userId = user.getUser_id();

        System.out.println("AccountController User ID = " + userId);

        // DAO
      UserDao ud=new UserDao();

        Account account = ud.getAccountByUserId(userId);

        // Account not found
        if (account == null) {
            System.out.println("Account not found");
            response.sendRedirect("CustomerDashboard.jsp");
            return;
        }

        // Send account to JSP
        request.setAttribute("account", account);

        // IMPORTANT: forward to JSP
        RequestDispatcher rd =
                request.getRequestDispatcher("MyAccount.jsp");

        rd.forward(request, response);
    }
}