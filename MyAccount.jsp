
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.Model.Account" %>
<%@ page import="com.Model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }

    Account account = (Account) request.getAttribute("account");
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Account | Bankora</title>

    <!-- This page uses its own CSS file -->
    
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/my-account.css?v=3">
</head>

<body>

<div class="bankora-layout">

    <!-- Sidebar -->
    <aside class="sidebar">

        <div class="brand">BANKORA</div>

        <div class="menu-heading">CUSTOMER MENU</div>

        <nav class="navigation">
            <a href="<%=ctx%>/CustomerDashboardController">
                <span class="menu-icon">&#9638;</span>
                Dashboard
            </a>

            <a href="<%=ctx%>/AccountController" class="active">
                <span class="menu-icon">&#128179;</span>
                My Account
            </a>

            <a href="<%=ctx%>/CustomerProfileController">
                <span class="menu-icon">&#9786;</span>
                My Profile
            </a>

            <a href="<%=ctx%>/CreateAccount.jsp">
                <span class="menu-icon">+</span>
                Create Account
            </a>

            <a href="<%=ctx%>/Deposite.jsp">
                <span class="menu-icon">&#8593;</span>
                Deposit Money
            </a>

            <a href="<%=ctx%>/Withdraw.jsp">
                <span class="menu-icon">&#8595;</span>
                Withdraw Money
            </a>

            <a href="<%=ctx%>/TransactionHistoryController">
                <span class="menu-icon">&#8635;</span>
                Transaction History
            </a>
        </nav>

        <a href="<%=ctx%>/LogoutController" class="logout-link">
            <span class="menu-icon">&#10162;</span>
            Logout
        </a>

    </aside>

    <!-- Main Content -->
    <main class="main-content">

        <header class="topbar">
            <div>
                <div class="welcome-title">Bankora Customer Portal</div>
                <div class="welcome-subtitle">
                    Manage your bank account
                </div>
            </div>

            <div class="user-info">
                <div class="user-avatar">
                    <%= user.getFullname() != null
                        && !user.getFullname().trim().isEmpty()
                        ? user.getFullname().trim().substring(0, 1).toUpperCase()
                        : "C" %>
                </div>

                <div>
                    <strong>
                        <%= user.getFullname() != null
                            ? user.getFullname() : "Customer" %>
                    </strong>
                    <small>Customer</small>
                </div>
            </div>
        </header>

        <section class="page-heading">
            <div>
                <h1>My Account</h1>
                <p>View your bank account information and current balance.</p>
            </div>

            <a class="back-button"
               href="<%=ctx%>/CustomerDashboardController">
                &#8592; Back to Dashboard
            </a>
        </section>

        <% if (account != null) { %>

        <!-- Available Balance -->
        <section class="balance-card">
            <div class="balance-label">Available Balance</div>

            <div class="balance-amount">
                &#8377; <%= String.format("%,.2f", account.getBalance()) %>
            </div>

            <div class="balance-note">
                Your current account balance
            </div>
        </section>

        <!-- Account Details -->
        <section class="content-card">

            <div class="card-heading">
                <div>
                    <h2>Account Details</h2>
                    <p>Your registered banking information</p>
                </div>
                <div class="bank-icon">&#127970;</div>
            </div>

            <div class="details-grid">

                <div class="detail-item">
                    <span class="detail-label">Account Number</span>
                    <strong class="detail-value">
                        <%= account.getAccountNumber() %>
                    </strong>
                </div>

                <div class="detail-item">
                    <span class="detail-label">Account Type</span>
                    <strong class="detail-value">
                        <%= account.getAccountType() != null
                            ? account.getAccountType() : "Not available" %>
                    </strong>
                </div>

                <div class="detail-item">
                    <span class="detail-label">Current Balance</span>
                    <strong class="detail-value">
                        &#8377; <%= String.format("%,.2f",
                            account.getBalance()) %>
                    </strong>
                </div>

                <div class="detail-item">
                    <span class="detail-label">Account Status</span>
                    <strong class="status-badge">
                        <%= account.getStatus() != null
                            ? account.getStatus() : "Not available" %>
                    </strong>
                </div>

                <div class="detail-item">
                    <span class="detail-label">Account Created</span>
                    <strong class="detail-value">
                        <%= account.getCreatedAt() != null
                            ? account.getCreatedAt() : "Not available" %>
                    </strong>
                </div>

            </div>
        </section>

        <!-- Quick Actions -->
        <section class="content-card">
            <div class="card-heading">
                <div>
                    <h2>Quick Actions</h2>
                    <p>Choose an action to manage your money.</p>
                </div>
            </div>

            <div class="quick-actions">
                <a href="<%=ctx%>/Deposite.jsp" class="action-link">
                    <span class="action-symbol">+</span>
                    <span>Deposit Money</span>
                </a>

                <a href="<%=ctx%>/Withdraw.jsp" class="action-link">
                    <span class="action-symbol">&#8722;</span>
                    <span>Withdraw Money</span>
                </a>

                <a href="<%=ctx%>/TransactionHistoryController"
                   class="action-link">
                    <span class="action-symbol">&#8635;</span>
                    <span>Transaction History</span>
                </a>
            </div>
        </section>

        <% } else { %>

        <section class="content-card empty-account">
            <div class="empty-icon">&#127970;</div>
            <h2>No Account Found</h2>
            <p>Your bank account details could not be loaded.</p>
            <a href="<%=ctx%>/CreateAccount.jsp" class="primary-button">
                Create Account
            </a>
        </section>

        <% } %>

        <footer class="footer">
            &copy; 2026 Bankora. Secure Banking Made Simple.
        </footer>

    </main>

</div>

</body>
</html>
