
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdraw Money | BANKORA</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/withdraw.css">
</head>
<body>

<nav class="navbar navbar-dark bankora-navbar">
    <div class="container">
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

<main class="container withdraw-container">
    <div class="withdraw-card">
        <div class="text-center mb-4">
            <div class="withdraw-icon">−</div>
            <h2>Withdraw Money</h2>
            <p class="text-muted">Withdraw money from your bank account</p>
        </div>

        <% if ("success".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success">
                Withdrawal completed successfully.
            </div>
        <% } %>

        <% if ("missing".equals(request.getParameter("error"))) { %>
            <div class="alert alert-warning">
                Please enter your account number and withdrawal amount.
            </div>
        <% } else if ("invalid".equals(request.getParameter("error"))) { %>
            <div class="alert alert-warning">
                Enter a valid account number and positive withdrawal amount.
            </div>
        <% } else if ("invalidaccount".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Account not found, or the account does not belong to you.
            </div>
        <% } else if ("insufficient".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Insufficient balance. Please enter a smaller amount.
            </div>
        <% } else if ("failed".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Withdrawal failed. Please try again.
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/WithDrawController"
              method="post">

            <div class="mb-3">
                <label for="accountNumber" class="form-label">Account Number</label>
                <input type="number" class="form-control"
                       id="accountNumber" name="accountNumber"
                       min="1" step="1" required
                       placeholder="Enter your account number">
            </div>

            <div class="mb-3">
                <label for="amount" class="form-label">Withdrawal Amount (₹)</label>
                <input type="number" class="form-control"
                       id="amount" name="amount"
                       min="0.01" step="0.01" required
                       placeholder="Enter amount to withdraw">
            </div>

            <div class="mb-4">
                <label for="description" class="form-label">Description</label>
                <textarea class="form-control"
                          id="description" name="description"
                          rows="3" maxlength="200"
                          placeholder="Optional description"></textarea>
            </div>

            <button type="submit" class="btn btn-withdraw w-100">
                Withdraw Money
            </button>
        </form>
    </div>
</main>

</body>
</html>
