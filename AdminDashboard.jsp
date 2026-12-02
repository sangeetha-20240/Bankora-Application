<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.Model.User" %>

<% 
    /* ==========================================
       SESSION CHECK
       ========================================== */

    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    /* ==========================================
       ADMIN ROLE CHECK
       ========================================== */

    if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("Login.jsp");
        return;
    }

    /* ==========================================
       ADMIN INFORMATION
       ========================================== */

    String fullname = user.getFullname();

    if (fullname == null || fullname.trim().isEmpty()) {
        fullname = "Administrator";
    }

    String email = user.getEmail();

    if (email == null || email.trim().isEmpty()) {
        email = "-";
    }

    String role = user.getRole();

    if (role == null || role.trim().isEmpty()) {
        role = "ADMIN";
    }

    String firstLetter =
            fullname.substring(0, 1).toUpperCase();


    /* ==========================================
       TEMPORARY DASHBOARD VALUES

       Later we will make these values
       dynamic from MySQL.
       ========================================== */

    %>
    	<% 	   
    		    Integer totalCustomers =
    		        (Integer) request.getAttribute("totalCustomers");

    		    Integer totalAccounts =
    		        (Integer) request.getAttribute("totalAccounts");

    		    Integer activeAccounts =
    		        (Integer) request.getAttribute("activeAccounts");

    		    Integer todaysTransactions =
    		        (Integer) request.getAttribute("todaysTransactions");

    		    if (totalCustomers == null) {
    		        totalCustomers = 0;
    		    }

    		    if (totalAccounts == null) {
    		        totalAccounts = 0;
    		    }

    		    if (activeAccounts == null) {
    		        activeAccounts = 0;
    		    }

    		    if (todaysTransactions == null) {
    		        todaysTransactions = 0;
    		    }
    		%>


<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">


<title>BANKORA | Admin Dashboard</title>


<!-- ==========================================
     BOOTSTRAP 5
     ========================================== -->

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<!-- ==========================================
     BOOTSTRAP ICONS
     ========================================== -->

<link
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
rel="stylesheet">


<!-- ==========================================
     INTERNAL CSS
     NO EXTERNAL CSS REQUIRED
     ========================================== -->

<style>

/* ==========================================
   GENERAL
   ========================================== */

* {
    box-sizing: border-box;
}

body {
    margin: 0;

    font-family:
        Arial,
        Helvetica,
        sans-serif;

    background: #f5f7fb;

    color: #212529;
}


/* ==========================================
   SIDEBAR
   ========================================== */

.sidebar {

    position: fixed;

    top: 0;
    left: 0;

    width: 250px;

    height: 100vh;

    background: #17202a;

    color: white;

    display: flex;

    flex-direction: column;

    z-index: 1000;

    box-shadow:
        2px 0 10px rgba(0,0,0,0.08);
}


/* ==========================================
   BANKORA LOGO
   ========================================== */

.brand {

    height: 80px;

    display: flex;

    align-items: center;

    padding-left: 25px;

    border-bottom:
        1px solid #2c3945;
}

.brand h2 {

    margin: 0;

    font-size: 28px;

    font-weight: 700;

    letter-spacing: 1px;
}

.brand h2 span {

    color: #3498db;
}


/* ==========================================
   SIDEBAR MENU
   ========================================== */

.menu {

    flex: 1;

    padding: 20px 12px;

    overflow-y: auto;
}


.menu-title {

    color: #8e9aa7;

    font-size: 12px;

    text-transform: uppercase;

    font-weight: 600;

    margin:
        5px 12px 12px;
}


.menu a {

    display: flex;

    align-items: center;

    gap: 13px;

    text-decoration: none;

    color: #dce3e8;

    padding: 12px 14px;

    margin-bottom: 5px;

    border-radius: 8px;

    font-size: 15px;

    transition: 0.2s;
}


.menu a i {

    font-size: 18px;

    width: 20px;

    text-align: center;
}


.menu a:hover {

    background: #263442;

    color: white;
}


.menu a.active {

    background: #3498db;

    color: white;
}


/* ==========================================
   LOGOUT
   ========================================== */

.logout-section {

    padding: 15px;

    border-top:
        1px solid #2c3945;
}


.logout {

    display: flex;

    align-items: center;

    gap: 12px;

    text-decoration: none;

    color: #ff6b6b;

    padding: 12px 15px;

    border-radius: 8px;

    font-size: 15px;
}


.logout:hover {

    background: #263442;

    color: #ff8787;
}


/* ==========================================
   MAIN CONTENT
   ========================================== */

.main {

    margin-left: 250px;

    min-height: 100vh;
}


/* ==========================================
   TOP BAR
   ========================================== */

.topbar {

    height: 80px;

    background: white;

    border-bottom:
        1px solid #e5e7eb;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 35px;
}


.page-title h4 {

    margin: 0;

    font-size: 22px;

    font-weight: 600;
}


.page-title small {

    color: #6c757d;

    font-size: 13px;
}


/* ==========================================
   ADMIN PROFILE
   ========================================== */

.profile {

    display: flex;

    align-items: center;

    gap: 10px;
}


.profile-avatar {

    width: 42px;

    height: 42px;

    border-radius: 50%;

    background: #3498db;

    color: white;

    display: flex;

    align-items: center;

    justify-content: center;

    font-weight: bold;

    font-size: 18px;
}


.profile-info {

    display: flex;

    flex-direction: column;
}


.profile-info strong {

    font-size: 14px;
}


.profile-info small {

    color: #6c757d;

    font-size: 12px;
}


/* ==========================================
   PAGE CONTENT
   ========================================== */

.content {

    padding: 30px;
}


/* ==========================================
   WELCOME BOX
   ========================================== */

.welcome-box {

    background: white;

    border:
        1px solid #e5e7eb;

    border-radius: 12px;

    padding: 25px;

    margin-bottom: 25px;
}


.welcome-box h3 {

    margin: 0 0 8px;

    font-size: 25px;

    font-weight: 600;
}


.welcome-box p {

    margin: 0;

    color: #6c757d;
}


/* ==========================================
   DASHBOARD CARDS
   ========================================== */

.dashboard-card {

    background: white;

    border:
        1px solid #e5e7eb;

    border-radius: 12px;

    padding: 24px;

    height: 100%;

    transition:
        transform 0.2s,
        box-shadow 0.2s;
}


.dashboard-card:hover {

    transform:
        translateY(-3px);

    box-shadow:
        0 8px 25px
        rgba(0,0,0,0.08);
}


.card-top {

    display: flex;

    align-items: center;

    justify-content: space-between;

    margin-bottom: 18px;
}


.card-icon {

    width: 48px;

    height: 48px;

    border-radius: 10px;

    background: #eaf4fb;

    color: #3498db;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 23px;
}


.card-label {

    color: #6c757d;

    font-size: 14px;

    margin-bottom: 8px;
}


.card-value {

    font-size: 28px;

    font-weight: 700;

    color: #212529;

    margin-bottom: 5px;
}


.card-small {

    color: #6c757d;

    font-size: 13px;
}


/* ==========================================
   QUICK ACTIONS
   ========================================== */

.section-box {

    background: white;

    border:
        1px solid #e5e7eb;

    border-radius: 12px;

    padding: 25px;

    margin-top: 25px;
}


.section-header {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 20px;
}


.section-header h5 {

    margin: 0;

    font-size: 18px;

    font-weight: 600;
}


.quick-action {

    display: flex;

    align-items: center;

    gap: 12px;

    padding: 16px;

    border:
        1px solid #e5e7eb;

    border-radius: 10px;

    text-decoration: none;

    color: #212529;

    background: white;

    transition: 0.2s;
}


.quick-action:hover {

    border-color: #3498db;

    color: #3498db;

    background: #f8fbfe;
}


.quick-action i {

    font-size: 22px;

    color: #3498db;
}


/* ==========================================
   SYSTEM INFORMATION
   ========================================== */

.system-info {

    background: white;

    border:
        1px solid #e5e7eb;

    border-radius: 12px;

    padding: 25px;

    margin-top: 25px;
}


.system-row {

    display: flex;

    justify-content: space-between;

    align-items: center;

    padding: 14px 0;

    border-bottom:
        1px solid #eeeeee;
}


.system-row:last-child {

    border-bottom: none;
}


.system-label {

    color: #6c757d;

    font-size: 14px;
}


.system-value {

    font-weight: 600;

    font-size: 14px;
}


.active-status {

    display: inline-block;

    padding: 5px 12px;

    border-radius: 20px;

    background: #d1e7dd;

    color: #0f5132;

    font-size: 12px;

    font-weight: 600;
}


/* ==========================================
   MOBILE SIDEBAR
   ========================================== */

#sidebarToggle {

    display: none;
}


.sidebar-toggle {

    display: none;

    position: fixed;

    top: 18px;

    left: 15px;

    width: 42px;

    height: 42px;

    background: #17202a;

    color: white;

    border-radius: 8px;

    align-items: center;

    justify-content: center;

    cursor: pointer;

    z-index: 1100;

    font-size: 21px;
}


.sidebar-overlay {

    display: none;

    position: fixed;

    inset: 0;

    background:
        rgba(0,0,0,0.4);

    z-index: 900;
}


/* ==========================================
   TABLET
   ========================================== */

@media (max-width: 991px) {

    .sidebar {

        left: -250px;

        transition: 0.3s;
    }


    #sidebarToggle:checked
    ~ .sidebar {

        left: 0;
    }


    #sidebarToggle:checked
    ~ .sidebar-overlay {

        display: block;
    }


    .sidebar-toggle {

        display: flex;
    }


    .main {

        margin-left: 0;
    }


    .topbar {

        padding-left: 75px;
    }

}


/* ==========================================
   MOBILE
   ========================================== */

@media (max-width: 576px) {

    .topbar {

        height: auto;

        min-height: 80px;

        padding-top: 15px;

        padding-bottom: 15px;
    }


    .profile-info {

        display: none;
    }


    .content {

        padding: 15px;
    }


    .welcome-box {

        padding: 20px;
    }


    .welcome-box h3 {

        font-size: 21px;
    }


    .dashboard-card {

        padding: 20px;
    }


    .section-box {

        padding: 18px;
    }

}

</style>

</head>


<body>


<!-- ==========================================
     MOBILE SIDEBAR TOGGLE
     ========================================== -->

<input type="checkbox"
       id="sidebarToggle">


<label for="sidebarToggle"
       class="sidebar-toggle">

    <i class="bi bi-list"></i>

</label>


<label for="sidebarToggle"
       class="sidebar-overlay">
</label>



<!-- ==========================================
     SIDEBAR
     ========================================== -->

<aside class="sidebar">


    <!-- BANKORA LOGO -->

    <div class="brand">

        <h2>
            BANK<span>ORA</span>
        </h2>

    </div>



    <!-- MENU -->

    <div class="menu">


        <!-- MAIN MENU -->

        <div class="menu-title">

            Main Menu

        </div>


        <a href="AdminDashboardController"
           class="active">

            <i class="bi bi-grid-1x2-fill"></i>

            Dashboard

        </a>


        <a href="CustomerListController">

            <i class="bi bi-people"></i>

            Customers

        </a>
        <a href="${pageContext.request.contextPath}/AdminCustomerRequestsController">
        <i class="bi bi-people"></i>
    			Customer Requests
			</a>


        <a href="ManageBankAccounts">

            <i class="bi bi-bank"></i>

            Accounts

        </a>


        <a href="AdminTransactionsController">

            <i class="bi bi-arrow-left-right"></i>

            Transactions

        </a>



        <!-- MANAGEMENT -->

        <div class="menu-title"
             style="margin-top: 25px;">

            Management

        </div>


        <a href="${pageContext.request.contextPath}/AdminRequestController">
   			 Customer Requests
		</a>


        


        <a href="AdminProfileController">

            <i class="bi bi-person-gear"></i>

            Admin Profile

        </a>



        


       

    </div>



    <!-- LOGOUT -->

    <div class="logout-section">

        <a href="LogoutController"
           class="logout">

            <i class="bi bi-box-arrow-right"></i>

            Logout

        </a>

    </div>


</aside>



<!-- ==========================================
     MAIN CONTENT
     ========================================== -->

<main class="main">


    <!-- ======================================
         TOP BAR
         ====================================== -->

    <header class="topbar">


        <div class="page-title">

            <h4>
                Admin Dashboard
            </h4>

            <small>
                BANKORA system administration
            </small>

        </div>



        <!-- ADMIN PROFILE -->

        <div class="profile">


            <div class="profile-avatar">

                <%= firstLetter %>

            </div>


            <div class="profile-info">

                <strong>
                    <%= fullname %>
                </strong>

                <small>
                    Administrator
                </small>

            </div>


        </div>


    </header>



    <!-- ======================================
         CONTENT
         ====================================== -->

    <section class="content">


        <!-- ==================================
             WELCOME
             ================================== -->

        <div class="welcome-box">

            <h3>

                Welcome,
                <%= fullname %>

            </h3>


            <p>

                Monitor and manage the
                BANKORA banking system.

            </p>

        </div>



        <!-- ==================================
             DASHBOARD STATISTICS
             ================================== -->

        <div class="row g-4">


            <!-- TOTAL CUSTOMERS -->

            <div class="col-12 col-sm-6 col-xl-3">

                <div class="dashboard-card">


                    <div class="card-top">

                        <div class="card-icon">

                            <i class="bi bi-people"></i>

                        </div>

                    </div>


                    <div class="card-label">

                        Total Customers

                    </div>


                    <div class="card-value">

                        <%= totalCustomers %>

                    </div>


                    <div class="card-small">

                        Registered customers

                    </div>


                </div>

            </div>



            <!-- TOTAL ACCOUNTS -->

            <div class="col-12 col-sm-6 col-xl-3">

                <div class="dashboard-card">


                    <div class="card-top">

                        <div class="card-icon">

                            <i class="bi bi-bank"></i>

                        </div>

                    </div>


                    <div class="card-label">

                        Total Accounts

                    </div>


                    <div class="card-value">

                        <%= totalAccounts %>

                    </div>


                    <div class="card-small">

                        All registered accounts

                    </div>


                </div>

            </div>



            <!-- ACTIVE ACCOUNTS -->

            <div class="col-12 col-sm-6 col-xl-3">

                <div class="dashboard-card">


                    <div class="card-top">

                        <div class="card-icon">

                            <i class="bi bi-check-circle"></i>

                        </div>

                    </div>


                    <div class="card-label">

                        Active Accounts

                    </div>


                    <div class="card-value">

                        <%= activeAccounts %>

                    </div>


                    <div class="card-small">

                        Currently active

                    </div>


                </div>

            </div>



            <!-- TODAY TRANSACTIONS -->

            <div class="col-12 col-sm-6 col-xl-3">

                <div class="dashboard-card">


                    <div class="card-top">

                        <div class="card-icon">

                            <i class="bi bi-arrow-left-right"></i>

                        </div>

                    </div>


                    <div class="card-label">

                        Today's Transactions

                    </div>


                    <div class="card-value">

                        <%= todaysTransactions %>

                    </div>


                    <div class="card-small">

                        Transactions today

                    </div>


                </div>

            </div>


        </div>



        <!-- ==================================
             QUICK ACTIONS
             ================================== -->

        <div class="section-box">


            <div class="section-header">

                <h5>
                    Quick Actions
                </h5>

            </div>


            <div class="row g-3">


                <div class="col-12 col-md-6 col-xl-3">

                    <a href="CustomerListController"
                       class="quick-action">

                        <i class="bi bi-people"></i>

                        <span>
                            Manage Customers
                        </span>

                    </a>

                </div>



                <div class="col-12 col-md-6 col-xl-3">

                    <a href="ManageBankAccountsController"
                       class="quick-action">

                        <i class="bi bi-bank"></i>

                        <span>
                            Manage Accounts
                        </span>

                    </a>

                </div>



                <div class="col-12 col-md-6 col-xl-3">

                    <a href="AdminTransactionsController"
                       class="quick-action">

                        <i class="bi bi-arrow-left-right"></i>

                        <span>
                            View Transactions
                        </span>

                    </a>

                </div>
                 <div class="col-12 col-md-6 col-xl-3">

                    <a href="AdminRequestController"
                       class="quick-action">

                       

                        <span>
                            Customer Request
                        </span>

                    </a>

                </div>
                 <div class="col-12 col-md-6 col-xl-3">

                    <a href="AdminProfileController"
                       class="quick-action">

                        

                        <span>
                            Admin Profile
                        </span>

                    </a>

                </div>



               


            </div>

        </div>



        <!-- ==================================
             SYSTEM INFORMATION
             ================================== -->

        <div class="system-info">


            


            <div class="system-row">

                <span class="system-label">

                    Logged-in Administrator

                </span>

                <span class="system-value">

                    <%= fullname %>

                </span>

            </div>


            <div class="system-row">

                <span class="system-label">

                    Email

                </span>

                <span class="system-value">

                    <%= email %>

                </span>

            </div>


            <div class="system-row">

                <span class="system-label">

                    Role

                </span>

                <span class="system-value">

                    <%= role %>

                </span>

            </div>


            <div class="system-row">

                <span class="system-label">

                    System Status

                </span>

                <span>

                    <span class="active-status">

                        SYSTEM ACTIVE

                    </span>

                </span>

            </div>


        </div>


    </section>


</main>



<!-- ==========================================
     BOOTSTRAP JS
     ========================================== -->

<script
src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>


</body>

</html>