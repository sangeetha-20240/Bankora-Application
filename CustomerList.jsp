<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.Model.User" %>

<%
    User admin = (User) session.getAttribute("user");

    if (admin == null ||
        !"ADMIN".equalsIgnoreCase(admin.getRole())) {
        response.sendRedirect("Login.jsp");
        return;
    }

    List<User> customers =
        (List<User>) request.getAttribute("customers");

    if (customers == null) {
        response.sendRedirect("CustomerListController");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bankora | Customer List</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        background: #f4f6fa;
        font-family: Arial, sans-serif;
        color: #253047;
    }

    .sidebar {
        width: 245px;
        height: 100vh;
        position: fixed;
        top: 0;
        left: 0;
        background: #17243a;
        color: white;
        padding: 25px 16px;
    }

    .brand {
        font-size: 25px;
        font-weight: bold;
        margin: 0 10px 35px;
        letter-spacing: 1px;
    }

    .nav-link {
        display: block;
        color: #d4dbea;
        padding: 13px 14px;
        margin-bottom: 8px;
        border-radius: 8px;
        text-decoration: none;
    }

    .nav-link i {
        margin-right: 12px;
    }

    .nav-link:hover,
    .nav-link.active {
        background: #304361;
        color: white;
    }

    .logout {
        position: absolute;
        bottom: 25px;
        left: 16px;
        right: 16px;
        color: #ffb8b8;
    }

    .main {
        margin-left: 245px;
        padding: 30px;
    }

    .topbar {
        background: white;
        padding: 20px 24px;
        border-radius: 12px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        margin-bottom: 25px;
        box-shadow: 0 3px 12px #1522380a;
    }

    .topbar h4 {
        margin: 0;
        font-weight: bold;
    }

    .admin-name {
        color: #53627a;
    }

    .content-card {
        background: white;
        border-radius: 12px;
        padding: 25px;
        box-shadow: 0 3px 12px #1522380a;
    }

    .page-heading {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
        margin-bottom: 20px;
    }

    .page-heading h5 {
        margin: 0 0 5px;
        font-weight: bold;
    }

    .table th {
        background: #f0f3f8;
        color: #4a5870;
        font-size: 13px;
        white-space: nowrap;
    }

    .table td {
        padding-top: 15px;
        padding-bottom: 15px;
        vertical-align: middle;
    }

    .customer-icon {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 36px;
        height: 36px;
        background: #e9efff;
        color: #3159ad;
        border-radius: 50%;
        margin-right: 9px;
        font-weight: bold;
    }

    .count {
        background: #e8efff;
        color: #3159ad;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 13px;
    }

    @media (max-width: 768px) {
        .sidebar {
            width: 70px;
            padding: 20px 8px;
        }

        .brand {
            font-size: 0;
            margin: 10px 0 30px;
            text-align: center;
        }

        .brand:after {
            content: "B";
            font-size: 25px;
        }

        .nav-link {
            text-align: center;
            font-size: 0;
            padding: 14px 5px;
        }

        .nav-link i {
            font-size: 20px;
            margin: 0;
        }

        .main {
            margin-left: 70px;
            padding: 15px;
        }

        .topbar {
            padding: 15px;
        }

        .content-card {
            padding: 15px;
        }
    }
</style>
</head>

<body>

<aside class="sidebar">
    <div class="brand">
        <i class="bi bi-bank2"></i> BANKORA
    </div>

    <a class="nav-link" href="AdminDashboardController">
        <i class="bi bi-grid"></i> Dashboard
    </a>

    <a class="nav-link active" href="CustomerListController">
        <i class="bi bi-people"></i> Customers
    </a>

    <a class="nav-link" href="LogoutController">
        <i class="bi bi-box-arrow-left"></i> Logout
    </a>
</aside>

<main class="main">

    <header class="topbar">
        <h4><i class="bi bi-people me-2"></i>Customer Management</h4>

        <div class="admin-name">
            <i class="bi bi-person-circle me-2"></i>
            <%= admin.getFullname() %>
        </div>
    </header>

    <section class="content-card">

        <div class="page-heading">
            <div>
                <h5>Registered Customers</h5>
                <p class="text-secondary mb-0">
                    Customers registered in BANKORA
                </p>
            </div>

            <span class="count">
                Total Customers: <%= customers.size() %>
            </span>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>USER ID</th>
                        <th>FULL NAME</th>
                        <th>EMAIL ADDRESS</th>
                        <th>ROLE</th>
                        <th>STATUS</th>
                    </tr>
                </thead>

                <tbody>
                <% if (customers.isEmpty()) { %>
                    <tr>
                        <td colspan="5" class="text-center py-5">
                            <i class="bi bi-people fs-1 text-secondary"></i>
                            <p class="mt-2 mb-0">
                                No registered customers found.
                            </p>
                        </td>
                    </tr>
                <% } else {
                    for (User customer : customers) {
                %>
                    <tr>
                        <td><%= customer.getUser_id() %></td>

                        <td>
                            <span class="customer-icon">
                                <%= customer.getFullname() != null
                                    && !customer.getFullname().isEmpty()
                                    ? customer.getFullname()
                                        .substring(0, 1).toUpperCase()
                                    : "C" %>
                            </span>
                            <strong>
                                <%= customer.getFullname() %>
                            </strong>
                        </td>

                        <td><%= customer.getEmail() %></td>

                        <td>
                            <span class="badge text-bg-primary">
                                <%= customer.getRole() %>
                            </span>
                        </td>

                        <td>
                            <span class="badge text-bg-success">
                                Registered
                            </span>
                        </td>
                    </tr>
                <%
                    }
                } %>
                </tbody>
            </table>
        </div>

        <a href="AdminDashboardController"
           class="btn btn-outline-secondary mt-3">
            <i class="bi bi-arrow-left me-1"></i>
            Back to Dashboard
        </a>

    </section>

</main>

</body>
</html>
