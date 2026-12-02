package com.controller;

import java.io.IOException;
import java.util.List;

import com.Dao.UserDao;
import com.Model.Account;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ManageBankAccounts")
public class ManageBankAccountsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from admin side");
    	System.out.println("request from admin account controller ");
    	System.out.println("************************");


        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User admin = (User) session.getAttribute("user");

        if (!"ADMIN".equalsIgnoreCase(admin.getRole())) {
            response.sendRedirect("Login.jsp");
            return;
        }

        try {
            UserDao dao=new UserDao();
            List<Account> accounts = dao.getAllAccounts();

            request.setAttribute("accounts", accounts);

            request.getRequestDispatcher("/ManageBankAccounts.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to load bank accounts. Check the Tomcat Console."
            );
        }
    }
}