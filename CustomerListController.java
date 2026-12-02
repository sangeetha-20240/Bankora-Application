
package com.controller;

import java.io.IOException;
import java.util.List;

import com.Dao.UserDao;
import com.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CustomerListController")
public class CustomerListController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("CustomerListController called");

        HttpSession session = request.getSession(false);
        System.out.println("request from manage the customer list controller");
        System.out.println("*******************************");

        if (session == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User admin = (User) session.getAttribute("user");

        if (admin == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        if (!"ADMIN".equalsIgnoreCase(admin.getRole())) {
            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Admin access required"
            );
            return;
        }

        UserDao dao = new UserDao();

        List<User> customers = dao.getAllCustomers();

        System.out.println("Customers found = " + customers.size());

        request.setAttribute("customers", customers);

        request.getRequestDispatcher("/CustomerList.jsp")
               .forward(request, response);
    }
}
