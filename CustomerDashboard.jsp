
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.Model.User" %>
<%@ page import="com.Model.Account" %>
<%@ page import="com.Model.Transaction" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.sql.Date" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    if (!"CUSTOMER".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String fullname = user.getFullname();

    if (fullname == null || fullname.trim().isEmpty()) {
        fullname = "Customer";
    }

    String initial = fullname.substring(0, 1).toUpperCase();

    // These values must be supplied by CustomerDashboardController.
    Account account = (Account) request.getAttribute("account");

    List<Transaction> recentTransactions =
        (List<Transaction>) request.getAttribute("recentTransactions");

    DecimalFormat moneyFormat = new DecimalFormat("#,##0.00");

    String accountNumber = "Not opened";
    String accountType = "No account";
    String accountStatus = "NOT OPENED";
    double balance = 0.0;

    if (account != null) {
        accountNumber = String.valueOf(account.getAccountNumber());
        accountType = account.getAccountType() != null
                ? account.getAccountType() : "N/A";
        accountStatus = account.getStatus() != null
                ? account.getStatus() : "UNKNOWN";
        balance = account.getBalance();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>BANKORA | Customer Dashboard</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/customer-dashboard.css">
</head>

<body>

<input type="checkbox" id="sidebarToggle">

<label for="sidebarToggle" class="sidebar-toggle">
    <i class="bi bi-list"></i>
</label>

<label for="sidebarToggle" class="sidebar-overlay"></label>

<aside class="sidebar">

    <div class="brand">
        <h2>BANK<span>ORA</span></h2>
    </div>

    <div class="menu">

        <div class="menu-title">Main Menu</div>

        <a href="${pageContext.request.contextPath}/CustomerDashboardController"
           class="active">
            <i class="bi bi-grid-1x2-fill"></i> Dashboard
        </a>
         <a href="${pageContext.request.contextPath}/CustomerRequestController">
   			
   			  <i class="bi bi-grid-1x2-fill"></i>My Request
		</a>

        <a href="${pageContext.request.contextPath}/CustomerProfileController">
            <i class="bi bi-person"></i> My Profile
        </a>

        <a href="${pageContext.request.contextPath}/CreateAccount.jsp">
            <i class="bi bi-person-plus"></i> Create Account
        </a>

        <a href="${pageContext.request.contextPath}/AccountController">
            <i class="bi bi-bank"></i> My Account
        </a>

        <a href="${pageContext.request.contextPath}/TransactionHistoryController">
            <i class="bi bi-arrow-left-right"></i> Transactions
        </a>

        <div class="menu-title mt-4">Banking</div>

        <a href="${pageContext.request.contextPath}/Deposite.jsp">
            <i class="bi bi-wallet2"></i> Deposit
        </a>

        <a href="${pageContext.request.contextPath}/Withdraw.jsp">
            <i class="bi bi-cash-stack"></i> Withdraw
        </a>

        <a href="${pageContext.request.contextPath}/Transfer.jsp">
            <i class="bi bi-send"></i> Transfer Money
        </a>

        <a href="${pageContext.request.contextPath}/TransactionHistoryController">
            <i class="bi bi-clock-history"></i> Transaction History
        </a>
        

        <a href="${pageContext.request.contextPath}/LogoutController"
           class="menu logout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
       

    </div>
</aside>

<main class="main">

    <header class="topbar">

        <div class="page-title">
            <h4>Customer Dashboard</h4>
            <small>Manage your banking account</small>
        </div>

        <div class="profile">

            <div class="profile-avatar">
                <%= initial %>
            </div>

            <div class="profile-info">
                <strong><%= fullname %></strong>
                <small>Customer</small>
            </div>

        </div>

    </header>

    <section class="content">

        <div class="welcome-box">
            <h3>Welcome back, <%= fullname %>!</h3>
            <p>Here is your current BANKORA account overview.</p>
        </div>

        <!-- ACCOUNT SUMMARY -->

        <div class="row g-4">

            <div class="col-12 col-sm-6 col-xl-4">
                <div class="dashboard-card">

                    <div class="card-icon">
                        <i class="bi bi-wallet2"></i>
                    </div>

                    <div class="card-label">Available Balance</div>

                    <div class="card-value">
                        ₹<%= moneyFormat.format(balance) %>
                    </div>

                    <div class="card-small">
                        Current account balance
                    </div>

                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-4">
                <div class="dashboard-card">

                    <div class="card-icon">
                        <i class="bi bi-credit-card"></i>
                    </div>

                    <div class="card-label">Account Number</div>

                    <div class="card-value">
                        <%= accountNumber %>
                    </div>

                    <div class="card-small">
                        <%= accountType %>
                    </div>

                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-4">
                <div class="dashboard-card">

                    <div class="card-icon">
                        <i class="bi bi-check-circle"></i>
                    </div>

                    <div class="card-label">Account Status</div>

                    <div class="card-value">
                        <span class="status-active">
                            <%= accountStatus %>
                        </span>
                    </div>

                    <div class="card-small">
                        <%= account != null
                            ? "Account information from database"
                            : "Create an account to get started" %>
                    </div>

                </div>
            </div>

        </div>

        <!-- QUICK ACTIONS -->

        <div class="section-box">

            <div class="section-header">
                <h5>Quick Actions</h5>
            </div>

            <div class="row g-3">

                <div class="col-12 col-md-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/Deposite.jsp"
                       class="quick-action">
                        <i class="bi bi-plus-lg"></i>
                        <span>Deposit Money</span>
                    </a>
                </div>

                <div class="col-12 col-md-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/Withdraw.jsp"
                       class="quick-action">
                        <i class="bi bi-dash-lg"></i>
                        <span>Withdraw Money</span>
                    </a>
                </div>

                <div class="col-12 col-md-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/Transfer.jsp"
                       class="quick-action">
                        <i class="bi bi-send"></i>
                        <span>Transfer Money</span>
                    </a>
                </div>

                <div class="col-12 col-md-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/TransactionHistoryController"
                       class="quick-action">
                        <i class="bi bi-clock-history"></i>
                        <span>Transaction History</span>
                    </a>
                </div>

            </div>
        </div>

        <!-- RECENT TRANSACTIONS -->

        <div class="section-box">

            <div class="section-header">
                <h5>Recent Transactions</h5>

                <a href="${pageContext.request.contextPath}/TransactionHistoryController"
                   class="btn btn-sm btn-outline-primary">
                    View All
                </a>
            </div>

            <div class="table-responsive">

                <table class="table align-middle">

                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Description</th>
                            <th>Type</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (recentTransactions != null
                                && !recentTransactions.isEmpty()) {

                            int count = 0;

                            for (Transaction transaction : recentTransactions) {

                                if (count >= 5) {
                                    break;
                                }

                                String type = transaction.getTransactionType();
                                String description = transaction.getDescription();
                                String status = transaction.getStatus();

                                if (type == null) type = "N/A";
                                if (description == null) description = "Transaction";
                                if (status == null) status = "UNKNOWN";

                                String typeUpper = type.toUpperCase();
                                boolean credit = typeUpper.contains("DEPOSIT")
                                        || typeUpper.contains("CREDIT");

                                Object dateObject = transaction.getTransactionDate();
                                String formattedDate = "N/A";

                                if (dateObject instanceof Timestamp) {
                                    formattedDate = new SimpleDateFormat("dd MMM yyyy")
                                            .format((Timestamp) dateObject);
                                } else if (dateObject instanceof Date) {
                                    formattedDate = new SimpleDateFormat("dd MMM yyyy")
                                            .format((Date) dateObject);
                                } else if (dateObject != null) {
                                    formattedDate = dateObject.toString();
                                }
                    %>

                        <tr>
                            <td><%= formattedDate %></td>

                            <td><%= description %></td>

                            <td>
                                <span class="<%= credit
                                    ? "amount-credit" : "amount-debit" %>">
                                    <%= type %>
                                </span>
                            </td>

                            <td class="<%= credit
                                ? "amount-credit" : "amount-debit" %>">
                                <%= credit ? "+" : "-" %> ₹<%=
                                    moneyFormat.format(transaction.getAmount()) %>
                            </td>

                            <td>
                                <span class="status-active">
                                    <%= status %>
                                </span>
                            </td>
                        </tr>

                    <%
                                count++;
                            }

                        } else {
                    %>

                        <tr>
                            <td colspan="5" class="text-center">
                                No transactions found.
                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

        </div>

    </section>

</main>

</body>
</html>
