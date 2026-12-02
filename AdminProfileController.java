package com.controller;

import java.io.IOException;
import java.sql.Connection;

import com.Dao.AdminProfileDao;
import com.Model.User;
import com.utily.DbConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminProfileController")
public class AdminProfileController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from admin side ");
        System.out.println("request from admin profile controller");
        System.out.println("*******************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User loggedUser = (User) session.getAttribute("user");

        if (loggedUser.getRole() == null ||
            !loggedUser.getRole().equalsIgnoreCase("admin")) {

            response.sendRedirect("CustomerDashboard.jsp");
            return;
        }

        DbConnection db = new DbConnection();

        try (Connection con = db.getconnection()) {

            AdminProfileDao dao=new AdminProfileDao();

            User admin = dao.getAdminProfileById(
                loggedUser.getUser_id()
            );

            if (admin == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Admin profile not found"
                );
                return;
            }

            request.setAttribute("admin", admin);

            request.getRequestDispatcher("/AdminProfile.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load admin profile.", e);
        }
    }
}