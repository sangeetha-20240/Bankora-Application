<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.Model.CustomerRequest" %>
<%@ page import="com.Model.User" %>

<%!
    private String esc(String value) {
        if (value == null) return "-";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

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

    List<CustomerRequest> requests =
        (List<CustomerRequest>) request.getAttribute("requests");

    String result = request.getParameter("result");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Bankora - Customer Requests</title>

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

    .navbar-brand {
        color: white;
        font-weight: bold;
    }

    .page-title {
        color: #17365d;
        font-weight: bold;
    }

    .content-box {
        background: white;
        padding: 24px;
        border-radius: 10px;
        box-shadow: 0 3px 12px rgba(0,0,0,0.08);
    }

    th {
        white-space: nowrap;
    }

    .action-form {
        min-width: 210px;
    }
</style>
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand" href="AdminDashboard.jsp">
            Bankora | Admin
        </a>

        <a href="AdminDashboardController"
           class="btn btn-outline-light btn-sm">
            Back to Dashboard
        </a>
    </div>
</nav>

<div class="container-fluid py-4">

    <h2 class="page-title mb-4">Customer Requests</h2>

    <% if ("updated".equals(result)) { %>
        <div class="alert alert-success">
            Request processed successfully.
        </div>
    <% } else if ("unchanged".equals(result)) { %>
        <div class="alert alert-warning">
            Request was not updated. It may already be processed
            or may not exist.
        </div>
    <% } %>

    <div class="content-box">

        <div class="table-responsive">

            <table class="table table-bordered table-hover align-middle">

                <thead class="table-dark">
                    <tr>
                        <th>Request ID</th>
                        <th>Customer</th>
                        <th>User ID</th>
                        <th>Request Type</th>
                        <th>Details</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Admin Remark</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    if (requests != null && !requests.isEmpty()) {
                        for (CustomerRequest r : requests) {

                            String status = r.getStatus() == null
                                          ? "UNKNOWN" : r.getStatus();
                %>

                    <tr>
                        <td><%= r.getRequestId() %></td>
                        <td><%= esc(r.getCustomerName()) %></td>
                        <td><%= r.getUserId() %></td>
                        <td><%= esc(r.getRequestType()) %></td>
                        <td><%= esc(r.getRequestDetails()) %></td>
                        <td><%= esc(r.getRequestDate()) %></td>

                        <td>
                            <% if ("PENDING".equalsIgnoreCase(status)) { %>
                                <span class="badge bg-warning text-dark">
                                    PENDING
                                </span>
                            <% } else if ("APPROVED".equalsIgnoreCase(status)) { %>
                                <span class="badge bg-success">
                                    APPROVED
                                </span>
                            <% } else if ("REJECTED".equalsIgnoreCase(status)) { %>
                                <span class="badge bg-danger">
                                    REJECTED
                                </span>
                            <% } else { %>
                                <span class="badge bg-secondary">
                                    <%= esc(status) %>
                                </span>
                            <% } %>
                        </td>

                        <td><%= esc(r.getAdminRemark()) %></td>

                        <td>
                            <% if ("PENDING".equalsIgnoreCase(status)) { %>

                                <form action="AdminRequestController"
                                      method="post"
                                      class="action-form">

                                    <input type="hidden"
                                           name="requestId"
                                           value="<%= r.getRequestId() %>">

                                    <input type="text"
                                           name="adminRemark"
                                           class="form-control form-control-sm mb-2"
                                           maxlength="500"
                                           placeholder="Admin remark">

                                    <button type="submit"
                                            name="action"
                                            value="approve"
                                            class="btn btn-success btn-sm">
                                        Approve
                                    </button>

                                    <button type="submit"
                                            name="action"
                                            value="reject"
                                            class="btn btn-danger btn-sm">
                                        Reject
                                    </button>

                                </form>

                            <% } else { %>

                                <span class="text-muted">Processed</span>

                            <% } %>
                        </td>
                    </tr>

                <%
                        }
                    } else {
                %>

                    <tr>
                        <td colspan="9" class="text-center py-4">
                            No customer requests found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

        <a href="AdminDashboard.jsp"
           class="btn btn-secondary mt-3">
            Back to Dashboard
        </a>

    </div>
</div>

</body>
</html>