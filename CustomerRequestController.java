package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;

import com.Dao.CustomerRequestDao;
import com.Model.CustomerRequest;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CustomerRequestController")
public class CustomerRequestController extends HttpServlet {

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

        if (user.getUser_id() <= 0
                || user.getRole() == null
                || !"CUSTOMER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        try {
            CustomerRequestDao dao = new CustomerRequestDao();

            request.setAttribute(
                "requests",
                dao.getRequestsByUserId(user.getUser_id()));

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("requests", Collections.emptyList());
            request.setAttribute(
                "error", "Unable to load your requests.");
        }

        request.getRequestDispatcher(
            "/CustomerRequest.jsp").forward(request, response);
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

        if (user.getUser_id() <= 0
                || user.getRole() == null
                || !"CUSTOMER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(context + "/Login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String type = request.getParameter("requestType");
        String details = request.getParameter("requestDetails");

        if (type == null || details == null
                || details.trim().isEmpty()
                || details.trim().length() > 1000) {
            response.sendRedirect(
                context + "/CustomerRequestController?result=failed");
            return;
        }

        type = type.trim();
        details = details.trim();

        if (!type.equals("ACCOUNT_ISSUE")
                && !type.equals("PROFILE_UPDATE")
                && !type.equals("TRANSACTION_ENQUIRY")
                && !type.equals("OTHER")) {
            response.sendRedirect(
                context + "/CustomerRequestController?result=failed");
            return;
        }

        CustomerRequest customerRequest = new CustomerRequest();
        customerRequest.setUserId(user.getUser_id());
        customerRequest.setRequestType(type);
        customerRequest.setRequestDetails(details);

        try {
            CustomerRequestDao dao = new CustomerRequestDao();

            boolean saved = dao.createRequest(customerRequest);

            response.sendRedirect(
                context + "/CustomerRequestController?result="
                + (saved ? "success" : "failed"));

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(
                context + "/CustomerRequestController?result=failed");
        }
    }
}