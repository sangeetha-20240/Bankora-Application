<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transfer Money | BANKORA</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/transfer.css">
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

<main class="container transfer-container">
    <div class="transfer-card">

        <div class="text-center mb-4">
            <div class="transfer-icon">⇄</div>
            <h2>Transfer Money</h2>
            <p class="text-muted">
                Transfer money securely to another Bankora account
            </p>
        </div>

        <% if ("success".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success">
                Money transferred successfully.
            </div>
        <% } %>

        <% if ("missing".equals(request.getParameter("error"))) { %>
            <div class="alert alert-warning">
                Please fill in all required fields.
            </div>
        <% } else if ("invalid".equals(request.getParameter("error"))) { %>
            <div class="alert alert-warning">
                Enter valid account numbers and a positive amount.
                Sender and receiver accounts must be different.
            </div>
        <% } else if ("sender".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Sender account not found or it does not belong to you.
            </div>
        <% } else if ("receiver".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Receiver account was not found or is not active.
            </div>
        <% } else if ("insufficient".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Insufficient balance for this transfer.
            </div>
        <% } else if ("inactive".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                The sender account is not active.
            </div>
        <% } else if ("failed".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger">
                Transfer failed. Please try again.
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/TransferController"
              method="post">

            <div class="mb-3">
                <label for="senderAccountNumber" class="form-label">
                    Your Account Number
                </label>
                <input type="number" class="form-control"
                       id="senderAccountNumber" name="senderAccountNumber"
                       min="1" step="1" required
                       placeholder="Enter your account number">
            </div>

            <div class="mb-3">
                <label for="receiverAccountNumber" class="form-label">
                    Receiver Account Number
                </label>
                <input type="number" class="form-control"
                       id="receiverAccountNumber" name="receiverAccountNumber"
                       min="1" step="1" required
                       placeholder="Enter receiver's account number">
            </div>

            <div class="mb-3">
                <label for="amount" class="form-label">
                    Transfer Amount (₹)
                </label>
                <input type="number" class="form-control"
                       id="amount" name="amount"
                       min="0.01" step="0.01" required
                       placeholder="Enter amount to transfer">
            </div>

            <div class="mb-4">
                <label for="description" class="form-label">
                    Description
                </label>
                <textarea class="form-control"
                          id="description" name="description"
                          rows="3" maxlength="200"
                          placeholder="Optional transfer note"></textarea>
            </div>

            <button type="submit" class="btn btn-transfer w-100">
                Transfer Money
            </button>
        </form>

    </div>
</main>

</body>
</html>