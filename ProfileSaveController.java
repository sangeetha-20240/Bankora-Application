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

@WebServlet("/ProfileSaveController")
public class ProfileSaveController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from customer side");
        System.out.println("requset from save profile controller");
        System.out.println("****************");

        if (session == null) {

            response.sendRedirect("Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {

            response.sendRedirect("Login.jsp");
            return;
        }

        System.out.println("=================================");
        System.out.println("ProfileSaveController called");
        System.out.println("User ID = " + user.getUser_id());

        CustomerProfile profile = new CustomerProfile();

        profile.setUserId(user.getUser_id());

        profile.setMobile(
            request.getParameter("mobile")
        );

        profile.setDateOfBirth(
            request.getParameter("date_of_birth")
        );

        profile.setGender(
            request.getParameter("gender")
        );

        profile.setAddress(
            request.getParameter("address")
        );

        profile.setCity(
            request.getParameter("city")
        );

        profile.setState(
            request.getParameter("state")
        );

        profile.setPincode(
            request.getParameter("pincode")
        );

        UserDao dao = new UserDao();

        String result = dao.saveProfile(profile);

        System.out.println("Profile save result = " + result);

        if ("success".equals(result)) {

            response.sendRedirect(
                request.getContextPath()
                + "/CustomerProfileController"
            );

        } else {

            response.sendRedirect(
                request.getContextPath()
                + "/EditProfileController"
            );
        }
    }
}