package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Set;

import com.Dao.CustomerRequestDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminRequestResponseController")
public class AdminRequestResponseController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final Set<String> ALLOWED_STATUSES =
        Set.of("PENDING", "IN_PROGRESS", "APPROVED", "REJECTED");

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
                || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                               "Admin access required.");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        try {
            int requestId = Integer.parseInt(
                request.getParameter("requestId"));

            String status = request.getParameter("status");
            String remark = request.getParameter("adminRemark");

            if (requestId <= 0 || status == null
                    || !ALLOWED_STATUSES.contains(status)
                    || remark == null || remark.trim().length() > 1000) {

                response.sendRedirect(
                    context + "/AdminCustomerRequestsController?result=failed");
                return;
            }

            CustomerRequestDao dao = new CustomerRequestDao();

            boolean updated = dao.updateRequestStatus(
                requestId, status, remark.trim());

            response.sendRedirect(
                context + "/AdminCustomerRequestsController?result="
                + (updated ? "success" : "failed"));

        } catch (NumberFormatException e) {
            response.sendRedirect(
                context + "/AdminCustomerRequestsController?result=failed");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(
                context + "/AdminCustomerRequestsController?result=failed");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath() + "/AdminCustomerRequestsController");
    }
}