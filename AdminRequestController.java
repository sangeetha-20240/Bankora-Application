package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import com.Dao.CustomerRequestDao;
import com.Model.CustomerRequest;
import com.Model.User;
import com.utily.DbConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminRequestController")
public class AdminRequestController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private boolean checkAdmin(HttpServletRequest request,
                               HttpServletResponse response)
                               throws IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from admin request controller");
        System.out.println("****************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("Login.jsp");
            return false;
        }

        User user = (User) session.getAttribute("user");

        if (user.getRole() == null ||
            !user.getRole().equalsIgnoreCase("admin")) {

            response.sendRedirect("CustomerDashboard.jsp");
            return false;
        }

        return true;
    }

    // Display all customer requests
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        if (!checkAdmin(request, response)) {
            return;
        }

        DbConnection db = new DbConnection();

        try (Connection con = db.getconnection()) {

            CustomerRequestDao dao = new CustomerRequestDao();

            List<CustomerRequest> requests = dao.getAllRequests();

            request.setAttribute("requests", requests);

            request.getRequestDispatcher("/AdminRequests.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Error loading customer requests", e);
        }
    }

    // Approve or reject a customer request
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        if (!checkAdmin(request, response)) {
            return;
        }

        try {
            int requestId = Integer.parseInt(
                request.getParameter("requestId"));

            String action = request.getParameter("action");
            String remark = request.getParameter("adminRemark");

            String status;

            if ("approve".equals(action)) {
                status = "APPROVED";
            } else if ("reject".equals(action)) {
                status = "REJECTED";
            } else {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid request action");
                return;
            }

            if (remark == null) {
                remark = "";
            }

            remark = remark.trim();

            if (remark.length() > 500) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Remark cannot exceed 500 characters");
                return;
            }

            DbConnection db = new DbConnection();

            try (Connection con = db.getconnection()) {

                CustomerRequestDao dao =
                    new CustomerRequestDao();

                boolean updated = dao.updateRequestStatus(
                    requestId, status, remark);

                if (updated) {
                    response.sendRedirect(
                        "AdminRequestController?result=updated");
                } else {
                    response.sendRedirect(
                        "AdminRequestController?result=unchanged");
                }
            }

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid request ID");
        } catch (Exception e) {
            throw new ServletException(
                "Error processing customer request", e);
        }
    }
}