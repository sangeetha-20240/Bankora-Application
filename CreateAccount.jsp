<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="com.Model.User" %>

<%
    String context = request.getContextPath();

    if (session.getAttribute("user") == null) {
        response.sendRedirect(context + "/Login.jsp");
        return;
    }

    User user = (User) session.getAttribute("user");

    if (!"CUSTOMER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(context + "/Login.jsp");
        return;
    }

    String message = request.getParameter("message");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | Bankora</title>

    <link rel="stylesheet"
          href="<%= context %>/css/create-account.css">
</head>
<body>

<header class="topbar">
    <a class="brand"
       href="<%= context %>/CustomerDashboardController">
        BANKORA
    </a>

    <nav>
        <a href="<%= context %>/CustomerDashboardController">Dashboard</a>
        <a href="<%= context %>/AccountController">My Account</a>
        <a href="<%= context %>/CustomerProfileController">My Profile</a>
        <a href="<%= context %>/LogoutController">Logout</a>
    </nav>
</header>

<main class="container">

    <section class="account-card">

        <h1>Create a New Account</h1>

        <p class="subtitle">
            Choose your account type and enter your initial deposit.
        </p>

        <% if ("created".equals(message)) { %>
            <div class="success">
                Account created successfully!
            </div>
        <% } %>

        <% if ("error".equals(message)) { %>
            <div class="error">
                Account creation failed. Please check your details.
            </div>
        <% } %>

        <form action="<%= context %>/CreateAccountController"
              method="post">

            <div class="form-group">
                <label for="accountType">Account Type</label>

                <select id="accountType"
                        name="accountType"
                        required>
                    <option value="">Select account type</option>
                    <option value="SAVINGS">Savings Account</option>
                    <option value="CURRENT">Current Account</option>
                </select>
            </div>

            <div class="form-group">
                <label for="initialDeposit">Initial Deposit (₹)</label>

                <input type="number"
                       id="initialDeposit"
                       name="initialDeposit"
                       min="0.01"
                       step="0.01"
                       placeholder="Enter initial deposit"
                       required>
            </div>

            <div class="note">
                Your account number will be generated automatically
                when the account is created.
            </div>

            <button type="submit">Create Account</button>

            <a class="back-link"
               href="<%= context %>/CustomerDashboardController">
                Back to Dashboard
            </a>

        </form>

    </section>

</main>

<footer>
    Bankora Banking System &copy; 2026
</footer>

</body>
</html>