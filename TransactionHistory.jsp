<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    Map<String, Object> account =
        (Map<String, Object>) request.getAttribute("account");

    List<Map<String, Object>> transactions =
        (List<Map<String, Object>>) request.getAttribute("transactions");

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction History | BANKORA</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/transaction-history.css">
</head>
<body>

<nav class="navbar navbar-dark bankora-navbar">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/CustomerDashboardController">
            BANKORA
        </a>

        <a class="btn btn-outline-light btn-sm"
           href="${pageContext.request.contextPath}/CustomerDashboardController">
            Back to Dashboard
        </a>
    </div>
</nav>

<main class="container-fluid page-container">

    <div class="page-heading">
        <div>
            <h1>Transaction History</h1>
            <p>View your account activity and transaction details.</p>
        </div>
    </div>

    <% if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
    <% } %>

    <% if (account == null) { %>

        <div class="empty-card">
            <div class="empty-icon">&#128179;</div>
            <h3>No Bank Account Found</h3>
            <p>
                You don't have an account linked to your login yet.
                Create an account to view your transactions.
            </p>
            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/CreateAccount.jsp">
                Create Account
            </a>
        </div>

    <% } else { %>

        <div class="account-summary">
            <div>
                <span class="summary-label">Account Number</span>
                <h3><%= account.get("account_number") %></h3>
            </div>

            <div>
                <span class="summary-label">Available Balance</span>
                <h3>
                    ₹<%= String.format("%.2f",
                        ((Number) account.get("balance")).doubleValue()) %>
                </h3>
            </div>

            <div>
                <span class="summary-label">Account Status</span>
                <h3><%= account.get("status") %></h3>
            </div>
        </div>

        <section class="history-card">
            <div class="history-heading">
                <h2>Recent Transactions</h2>
                <span class="transaction-count">
                    <%= transactions == null ? 0 : transactions.size() %> records
                </span>
            </div>

            <% if (transactions == null || transactions.isEmpty()) { %>

                <div class="no-transactions">
                    <h4>No transactions yet</h4>
                    <p>Your deposits, withdrawals and transfers will appear here.</p>
                </div>

            <% } else { %>

                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead>
                            <tr>
                                <th>Transaction ID</th>
                                <th>Type</th>
                                <th>Amount</th>
                                <th>Balance After</th>
                                <th>Description</th>
                                <th>Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>

                        <tbody>
                        <% for (Map<String, Object> tx : transactions) {
                            String type = String.valueOf(tx.get("transaction_type"));
                            boolean incoming =
                                "DEPOSIT".equalsIgnoreCase(type)
                                || "CREDIT".equalsIgnoreCase(type);
                        %>
                            <tr>
                                <td>#<%= tx.get("transaction_id") %></td>
                                <td>
                                    <span class="type-badge
                                        <%= incoming ? "type-credit" :
                                            ("WITHDRAW".equalsIgnoreCase(type)
                                            ? "type-debit" : "type-transfer") %>">
                                        <%= type %>
                                    </span>
                                </td>
                                <td class="<%= incoming ? "amount-credit" :
                                                   "amount-debit" %>">
                                    <%= incoming ? "+" : "-" %>₹<%=
                                        String.format("%.2f",
                                            ((Number) tx.get("amount")).doubleValue()) %>
                                </td>
                                <td>₹<%= String.format("%.2f",
                                    ((Number) tx.get("balance_after")).doubleValue()) %></td>
                                <td><%= tx.get("description") == null
                                    ? "-" : tx.get("description") %></td>
                                <td><%= tx.get("transaction_date") == null
                                    ? "-" : tx.get("transaction_date") %></td>
                                <td><%= tx.get("status") == null
                                    ? "-" : tx.get("status") %></td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>

            <% } %>
        </section>

    <% } %>

</main>

</body>
</html>