
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.Model.User" %>
<%
    User loggedUser = (User) session.getAttribute("user");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Money | BANKORA</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/deposite.css?v=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<nav class="navbar navbar-expand-lg bankora-navbar">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/CustomerDashboardController">
            BANKORA
        </a>

        <button class="navbar-toggler bg-light" type="button"
                data-bs-toggle="collapse" data-bs-target="#bankoraNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="bankoraNav">
            <div class="navbar-nav ms-auto">
                <a class="nav-link"
                   href="${pageContext.request.contextPath}/CustomerDashboardController">
                    Dashboard
                </a>

                <a class="nav-link"
                   href="${pageContext.request.contextPath}/AccountController">
                    My Account
                </a>

                <a class="nav-link"
                   href="${pageContext.request.contextPath}/CustomerProfileController">
                    My Profile
                </a>

                <a class="nav-link active"
                   href="${pageContext.request.contextPath}/Deposite.jsp">
                    Deposit
                </a>

                <a class="nav-link"
                   href="${pageContext.request.contextPath}/TransactionHistoryController">
                    Transactions
                </a>

                <a class="nav-link"
                   href="${pageContext.request.contextPath}/LogoutController">
                    Logout
                </a>
            </div>
        </div>
    </div>
</nav>

<main class="deposit-container">

    <div class="page-heading">
        <div>
            <h1>Deposit Money</h1>
            <p>Add money to your BANKORA account securely.</p>
        </div>

        <a class="back-button"
           href="${pageContext.request.contextPath}/CustomerDashboardController">
            Back to Dashboard
        </a>
    </div>

    <div class="deposit-layout">

        <section class="deposit-card">

            <div class="card-heading">
                <div class="rupee-icon">₹</div>
                <div>
                    <h2>Deposit Details</h2>
                    <p>Enter your account number and deposit details.</p>
                </div>
            </div>

            <% if ("success".equals(request.getParameter("success"))) { %>
                <div class="alert alert-success">
                    Deposit completed successfully!
                    Check your updated balance and transaction history.
                </div>
            <% } %>

            <% if ("invalidaccount".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger">
                    Account not found or it does not belong to your account.
                    Please verify the account number.
                </div>
            <% } else if ("missing".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger">
                    Please enter your account number and deposit amount.
                </div>
            <% } else if ("invalid".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger">
                    Enter a valid account number and an amount greater than ₹0.
                </div>
            <% } else if ("failed".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger">
                    Deposit failed. Please check your details and try again.
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/DepositeController"
                  method="post">

                <div class="form-group">
                    <label for="accountNumber">Account Number</label>
                    <input type="number"
                           id="accountNumber"
                           name="accountNumber"
                           class="form-control deposit-input"
                           placeholder="Enter your account number"
                           min="1"
                           step="1"
                           required>
                    <small>Enter the account number you want to deposit into.</small>
                </div>

                <div class="form-group">
                    <label for="amount">Deposit Amount (₹)</label>
                    <input type="number"
                           id="amount"
                           name="amount"
                           class="form-control deposit-input"
                           placeholder="Enter amount"
                           min="0.01"
                           step="0.01"
                           required>
                    <small>Enter an amount greater than ₹0.</small>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <input type="text"
                           id="description"
                           name="description"
                           class="form-control deposit-input"
                           placeholder="Example: Cash deposit"
                           maxlength="200">
                </div>

                <div class="button-row">
                    <button type="submit" class="deposit-button">
                        Deposit Money
                    </button>

                    <a class="cancel-button"
                       href="${pageContext.request.contextPath}/CustomerDashboardController">
                        Cancel
                    </a>
                </div>

            </form>
        </section>

        <aside class="information-card">
            <h2>Before You Deposit</h2>

            <div class="instruction">
                <span>01</span>
                <div>
                    <h3>Enter account number</h3>
                    <p>Check the account number carefully.</p>
                </div>
            </div>

            <div class="instruction">
                <span>02</span>
                <div>
                    <h3>Enter the amount</h3>
                    <p>Provide the amount you wish to deposit.</p>
                </div>
            </div>

            <div class="instruction">
                <span>03</span>
                <div>
                    <h3>View your transaction</h3>
                    <p>After a successful deposit, check your balance and history.</p>
                </div>
            </div>

            <a class="history-link"
               href="${pageContext.request.contextPath}/TransactionHistoryController">
                View Transaction History →
            </a>
        </aside>

    </div>

    <footer class="page-footer">
        BANKORA — Secure Banking
    </footer>

</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
