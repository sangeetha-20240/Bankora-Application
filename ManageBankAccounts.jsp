<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.Model.Account" %>
<%@ page import="com.Model.User" %>

<%
    User admin = (User) session.getAttribute("user");

    if (admin == null || !"ADMIN".equalsIgnoreCase(admin.getRole())) {
        response.sendRedirect("Login.jsp");
        return;
    }

    List<Account> accounts =
        (List<Account>) request.getAttribute("accounts");

    if (accounts == null) {
        response.sendRedirect("ManageBankAccounts");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Bankora - Manage Bank Accounts</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
body {
    background: #f3f6fa;
    font-family: Arial, sans-serif;
    color: #263445;
}
.topbar {
    background: #183b56;
    color: white;
    padding: 18px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}
.brand {
    font-size: 24px;
    font-weight: bold;
    color: white;
    text-decoration: none;
}
.logout {
    color: white;
    text-decoration: none;
}
.content {
    padding: 30px;
}
.panel {
    background: white;
    border-radius: 10px;
    padding: 22px;
    box-shadow: 0 3px 12px rgba(0,0,0,.06);
}
.table th {
    background: #183b56;
    color: white;
    white-space: nowrap;
}
.table td {
    vertical-align: middle;
}
.balance {
    font-weight: bold;
    color: #198754;
    white-space: nowrap;
}
.back-link {
    text-decoration: none;
    color: #183b56;
    font-weight: bold;
}
</style>
</head>

<body>

<div class="topbar">
    <a class="brand" href="AdminDashboardController">BANKORA</a>
    <a class="logout" href="LogoutController">Logout</a>
</div>

<div class="content">

    <a class="back-link" href="AdminDashboardController">
        &larr; Back to Admin Dashboard
    </a>

    <h2 class="mt-4">Manage Bank Accounts</h2>
    <p class="text-secondary">
        View account information for registered customers.
    </p>

    <div class="panel mt-4">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5>All Accounts</h5>
            <span class="badge bg-primary">
                Total: <%= accounts.size() %>
            </span>
        </div>

        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>Account ID</th>
                        <th>User ID</th>
                        <th>Account Number</th>
                        <th>Account Type</th>
                        <th>Balance</th>
                        <th>Status</th>
                        <th>Created At</th>
                    </tr>
                </thead>

                <tbody>
                <% if (accounts.isEmpty()) { %>
                    <tr>
                        <td colspan="7" class="text-center">
                            No accounts found.
                        </td>
                    </tr>
                <% } else {
                    for (Account account : accounts) { %>
                    <tr>
                        <td><%= account.getAccountId() %></td>
                        <td><%= account.getUserId() %></td>
                        <td><%= account.getAccountNumber() %></td>
                        <td><%= account.getAccountType() %></td>
                        <td class="balance">
                            ₹ <%= String.format("%,.2f", account.getBalance()) %>
                        </td>
                        <td><%= account.getStatus() == null
                                ? "N/A" : account.getStatus() %></td>
                        <td><%= account.getCreatedAt() == null
                                ? "N/A" : account.getCreatedAt() %></td>
                    </tr>
                <%  }
                   } %>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>