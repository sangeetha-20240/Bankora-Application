package com.controller;

import java.io.IOException;
import com.Dao.UserDao;
import com.Model.CustomerProfile;
import com.Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CustomerProfileController")
public class CustomerProfileController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from the customer profile controller");
        System.out.println("*****************************");

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"CUSTOMER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(
                request.getContextPath() + "/Login.jsp"
            );
            return;
        }

        try {
            UserDao dao = new UserDao();

            CustomerProfile profile =
                dao.getProfileByUserId(user.getUser_id());

            request.setAttribute("profile", profile);

            request.getRequestDispatcher("/CustomerProfile.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load customer profile", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
    HttpServletResponse response)
    throws ServletException, IOException {

    HttpSession session = request.getSession(false);

    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(
            request.getContextPath() + "/Login.jsp"
        );
        return;
    }

    User user = (User) session.getAttribute("user");

    if (!"CUSTOMER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(
            request.getContextPath() + "/Login.jsp"
        );
        return;
    }

    CustomerProfile profile = new CustomerProfile();

    profile.setUserId(user.getUser_id());
    profile.setMobile(request.getParameter("mobile"));
    profile.setDateOfBirth(request.getParameter("date_of_birth"));
    profile.setGender(request.getParameter("gender"));
    profile.setAddress(request.getParameter("address"));
    profile.setCity(request.getParameter("city"));
    profile.setState(request.getParameter("state"));
    profile.setPincode(request.getParameter("pincode"));

    UserDao dao = new UserDao();
    String saved = dao.saveOrUpdateProfile(profile);

    if (saved.endsWith(saved)) {
        response.sendRedirect(
            request.getContextPath()
            + "/CustomerProfileController?message=success"
        );
    } else {
        response.sendRedirect(
            request.getContextPath()
            + "/CustomerProfileController?message=error"
        );
    }

    }
}