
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

@WebServlet("/EditProfileController")
public class EditProfileController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        System.out.println("request from customer side");
        System.out.println("requset from edit profile controller");

        System.out.println("*********************");


        if (session == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        UserDao dao = new UserDao();

        CustomerProfile profile =
                dao.getProfileByUserId(user.getUser_id());

        if (profile == null) {
            profile = new CustomerProfile();

            profile.setUserId(user.getUser_id());
            profile.setFullname(user.getFullname());
            profile.setEmail(user.getEmail());
            profile.setRole(user.getRole());
        }

        request.setAttribute("profile", profile);

        request.getRequestDispatcher("EditProfile.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        CustomerProfile profile = new CustomerProfile();

        profile.setUserId(user.getUser_id());
        profile.setFullname(user.getFullname());
        profile.setEmail(user.getEmail());
        profile.setRole(user.getRole());

        profile.setMobile(request.getParameter("mobile"));
        profile.setDateOfBirth(request.getParameter("date_of_birth"));
        profile.setGender(request.getParameter("gender"));
        profile.setAddress(request.getParameter("address"));
        profile.setCity(request.getParameter("city"));
        profile.setState(request.getParameter("state"));
        profile.setPincode(request.getParameter("pincode"));

        UserDao dao = new UserDao();

        String result = dao.saveProfile(profile);

        if ("success".equals(result)) {
            response.sendRedirect(
                request.getContextPath() + "/CustomerProfileController"
            );
        } else {
            request.setAttribute("profile", profile);
            request.setAttribute("error",
                    "Profile could not be saved.");

            request.getRequestDispatcher("EditProfile.jsp")
                   .forward(request, response);
        }
    }
}