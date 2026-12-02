package com.controller;

import java.io.IOException;

import com.Dao.UserDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterController")
public class RegisterController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
    	
    	System.out.println("reuest from the register page");
    	System.out.println("*****************************");

        String fullname =
                request.getParameter("fullname");

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");
        String role=request.getParameter("role");

        System.out.println("Fullname = " + fullname);
        System.out.println("Email = " + email);
        System.out.println("Password = " + password);
        System.out.println("role="+role);
        


    

        User user = new User();

        user.setFullname(fullname);
        user.setEmail(email);
        user.setPassword(password);

        // New users are customers
       user.setRole(role);


        UserDao dao = new UserDao();

        String result = dao.register(user);


        if (result.equals("success")) {

            response.sendRedirect("Login.jsp");

        } else {

            response.sendRedirect("Register.jsp?error=failed");

        }

    }
}