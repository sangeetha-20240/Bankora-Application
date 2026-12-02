package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;

import com.Dao.CustomerRequestDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminCustomerRequestsController")
public class AdminCustomerRequestsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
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
                || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                               "Admin access required.");
            return;
        }

        try {
            CustomerRequestDao dao = new CustomerRequestDao();

            request.setAttribute("requests", dao.getAllRequests());

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("requests", Collections.emptyList());
            request.setAttribute(
                "error", "Unable to load customer requests.");
        }

        request.getRequestDispatcher(
            "/AdminCustomerRequests.jsp").forward(request, response);
    }
}