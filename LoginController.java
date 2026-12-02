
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

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("Request from login page");
        System.out.println("Email = " + email);

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?error=invalid");
            return;
        }

        UserDao userDao = new UserDao();
        User user = userDao.loginuser(email.trim(), password);

        if (user == null) {
            System.out.println("Login failed: no matching user");

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?error=invalid");
            return;
        }

        String role = user.getRole();

        if (role == null) {
            System.out.println("Login failed: user role is missing");

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?error=role");
            return;
        }

        role = role.trim();

        System.out.println("Login successful");
        System.out.println("User ID = " + user.getUser_id());
        System.out.println("Role = " + role);

        if (!"ADMIN".equalsIgnoreCase(role)
                && !"CUSTOMER".equalsIgnoreCase(role)) {

            response.sendRedirect(
                request.getContextPath() + "/Login.jsp?error=role");
            return;
        }

        // Clear any previous session and create a fresh one.
        HttpSession oldSession = request.getSession(false);

        if (oldSession != null) {
            oldSession.invalidate();
        }

        HttpSession session = request.getSession(true);

        // IMPORTANT: Store the complete User object, not the fullname String.
        session.setAttribute("user", user);
        session.setAttribute("user_id", user.getUser_id());
        session.setAttribute("role", role);

        session.setMaxInactiveInterval(30 * 60);

        if ("ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(
                request.getContextPath() + "/AdminDashboardController");
        } else {
            response.sendRedirect(
                request.getContextPath() + "/CustomerDashboardController");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath() + "/Login.jsp");
    }
}
