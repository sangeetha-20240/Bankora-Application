
<%@ page import="com.Model.User" %>

<%
    User admin = (User) request.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("AdminProfileController");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile | Bankora</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        .navbar {
            background: #172554;
            padding: 16px 35px;
        }

        .navbar-brand {
            color: #ffffff;
            font-size: 24px;
            font-weight: bold;
        }

        .navbar-brand:hover {
            color: #dbeafe;
        }

        .nav-link {
            color: #ffffff;
            margin-left: 18px;
            font-weight: 500;
        }

        .nav-link:hover {
            color: #93c5fd;
        }

        .page-container {
            max-width: 850px;
            margin: 45px auto;
            padding: 0 18px;
        }

        .page-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .page-heading h2 {
            color: #172554;
            font-weight: bold;
        }

        .page-heading p {
            color: #6b7280;
            margin-top: 8px;
        }

        .profile-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 35px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            border-top: 5px solid #2563eb;
        }

        .profile-icon {
            width: 85px;
            height: 85px;
            border-radius: 50%;
            background: #dbeafe;
            color: #1d4ed8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            font-weight: bold;
            margin: 0 auto 15px;
        }

        .admin-name {
            text-align: center;
            color: #172554;
            font-size: 23px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .admin-role {
            text-align: center;
            margin-bottom: 30px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            padding: 17px 5px;
            border-bottom: 1px solid #e5e7eb;
        }

        .info-label {
            color: #6b7280;
            font-weight: 600;
        }

        .info-value {
            color: #111827;
            text-align: right;
            overflow-wrap: anywhere;
        }

        .button-area {
            display: flex;
            justify-content: center;
            margin-top: 30px;
        }

        .back-btn {
            background: #1d4ed8;
            color: #ffffff;
            border: none;
            padding: 11px 25px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
        }

        .back-btn:hover {
            background: #1e40af;
            color: #ffffff;
        }

        footer {
            text-align: center;
            padding: 20px;
            color: #6b7280;
            margin-top: 35px;
        }

        @media (max-width: 576px) {
            .navbar {
                padding: 14px 18px;
            }

            .profile-card {
                padding: 22px 18px;
            }

            .info-row {
                flex-direction: column;
                gap: 7px;
            }

            .info-value {
                text-align: left;
            }
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand" href="AdminDashboardController">
            BANKORA
        </a>

        <button class="navbar-toggler bg-light" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#adminNavbar"
                aria-controls="adminNavbar"
                aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="AdminDashboardController">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="AdminProfileController">My Profile</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="LogoutController">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="page-container">

    <div class="page-heading">
        <h2>Admin Profile</h2>
        <p>View your Bankora administrator account details</p>
    </div>

    <div class="profile-card">

        <div class="profile-icon">
            <%= admin.getFullname() != null && !admin.getFullname().isEmpty()
                ? admin.getFullname().substring(0, 1).toUpperCase()
                : "A" %>
        </div>

        <div class="admin-name">
            <%= admin.getFullname() %>
        </div>

        <div class="admin-role">
            <span class="badge bg-primary">
                <%= admin.getRole() %>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Admin ID</span>
            <span class="info-value"><%= admin.getUser_id() %></span>
        </div>

        <div class="info-row">
            <span class="info-label">Full Name</span>
            <span class="info-value"><%= admin.getFullname() %></span>
        </div>

        <div class="info-row">
            <span class="info-label">Email Address</span>
            <span class="info-value"><%= admin.getEmail() %></span>
        </div>

        <div class="info-row">
            <span class="info-label">Account Role</span>
            <span class="info-value"><%= admin.getRole() %></span>
        </div>

        <div class="button-area">
            <a href="AdminDashboardController" class="back-btn">
                Back to Dashboard
            </a>
        </div>

    </div>
</div>

<footer>
    &copy; 2026 Bankora Banking System. All rights reserved.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
