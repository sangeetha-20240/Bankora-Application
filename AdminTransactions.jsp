
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.Model.Transaction" %>
<%@ page import="com.Model.User" %>

<%
    User loggedUser = (User) session.getAttribute("user");

    if (loggedUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    if (loggedUser.getRole() == null ||
        !loggedUser.getRole().equalsIgnoreCase("admin")) {
        response.sendRedirect("CustomerDashboard.jsp");
        return;
    }

    List<Transaction> transactions =
        (List<Transaction>) request.getAttribute("transactions");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Bankora - All Transactions</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
    body {
        background: #f4f6f9;
        font-family: Arial, sans-serif;
    }

    .navbar {
        background: #17365d;
    }

    .navbar-brand, .navbar a {
        color: white;
        text-decoration: none;
    }

    .page-title {
        color: #17365d;
        font-weight: 700;
    }

    .table-container {
        background: white;
        padding: 24px;
        border-radius: 10px;
        box-shadow: 0 3px 12px rgba(0,0,0,0.08);
    }

    th {
        white-space: nowrap;
    }

    td {
        vertical-align: middle;
    }
</style>
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="AdminDashboard.jsp">
            Bankora | Admin
        </a>

        <a class="btn btn-outline-light btn-sm"
           href="AdminDashboard.jsp">Back to Dashboard</a>
    </div>
</nav>

<div class="container-fluid py-4">

    <h2 class="page-title mb-4">All Transactions</h2>

    <div class="table-container">

        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle">

                <thead class="table-dark">
                    <tr>
                        <th>Transaction ID</th>
                        <th>Account ID</th>
                        <th>Type</th>
                        <th>Amount (₹)</th>
                        <th>Balance After (₹)</th>
                        <th>Description</th>
                        <th>Date</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    if (transactions != null && !transactions.isEmpty()) {
                        for (Transaction t : transactions) {
                %>
                    <tr>
                        <td><%= t.getTransactionId() %></td>
                        <td><%= t.getAccountId() %></td>
                        <td><%= t.getTransactionType() %></td>
                        <td>₹ <%= String.format("%.2f", t.getAmount()) %></td>
                        <td>₹ <%= String.format("%.2f", t.getBalanceAfter()) %></td>
                        <td><%= t.getDescription() == null ? "-" : t.getDescription() %></td>
                        <td><%= t.getTransactionDate() == null ? "-" : t.getTransactionDate() %></td>
                        <td>
                            <span class="badge
                                <%= "SUCCESS".equalsIgnoreCase(t.getStatus())
                                    ? "bg-success" : "bg-danger" %>">
                                <%= t.getStatus() == null ? "UNKNOWN" : t.getStatus() %>
                            </span>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="8" class="text-center py-4">
                            No transactions found.
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>

            </table>
        </div>

        <a href="AdminDashboard.jsp" class="btn btn-secondary mt-3">
            Back to Dashboard
        </a>

    </div>
</div>

</body>
</html>
