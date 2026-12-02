<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.Model.CustomerRequest" %>

<%
    List<CustomerRequest> requests =
        (List<CustomerRequest>) request.getAttribute("requests");

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Customer Requests | BANKORA</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-requests.css">
</head>
<body>

<nav class="navbar navbar-dark bankora-navbar">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/AdminDashboardController">
            BANKORA ADMIN
        </a>

        <a class="btn btn-outline-light btn-sm"
           href="${pageContext.request.contextPath}/AdminDashboardController">
            Dashboard
        </a>
    </div>
</nav>

<main class="container-fluid page-container">

    <h2>Customer Requests</h2>
    <p class="text-muted">Review requests and send your response.</p>

    <% if ("success".equals(request.getParameter("result"))) { %>
        <div class="alert alert-success">
            Request updated successfully.
        </div>
    <% } else if ("failed".equals(request.getParameter("result"))) { %>
        <div class="alert alert-danger">
            Unable to update the request. Please check the details.
        </div>
    <% } %>

    <% if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
    <% } %>

    <section class="requests-card">
        <% if (requests == null || requests.isEmpty()) { %>
            <div class="empty-state">
                <h4>No customer requests</h4>
                <p>New requests submitted by customers will appear here.</p>
            </div>
        <% } else { %>

            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Customer</th>
                            <th>Email</th>
                            <th>Request</th>
                            <th>Details</th>
                            <th>Date</th>
                            <th>Current Status</th>
                            <th>Admin Response</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% for (CustomerRequest r : requests) { %>
                        <tr>
                            <td><%= r.getRequestId() %></td>
                            <td><%= r.getCustomerName() == null
                                ? "Customer" : r.getCustomerName() %></td>
                            <td><%= r.getCustomerEmail() == null
                                ? "-" : r.getCustomerEmail() %></td>
                            <td><%= r.getRequestType() %></td>
                            <td class="details-cell">
                                <%= r.getRequestDetails() %>
                            </td>
                            <td><%= r.getRequestDate() == null
                                ? "-" : r.getRequestDate() %></td>
                            <td>
                                <span class="status-badge">
                                    <%= r.getStatus() %>
                                </span>
                            </td>
                            <td class="remark-cell">
                                <%= r.getAdminRemark() == null
                                    ? "-" : r.getAdminRemark() %>
                            </td>
                            <td>
                                <form method="post"
                                      action="${pageContext.request.contextPath}/AdminRequestResponseController"
                                      class="response-form">

                                    <input type="hidden" name="requestId"
                                           value="<%= r.getRequestId() %>">

                                    <label class="form-label">Update status</label>
                                    <select name="status"
                                            class="form-select mb-2" required>
                                        <option value="PENDING"
                                            <%= "PENDING".equals(r.getStatus())
                                                ? "selected" : "" %>>
                                            Pending
                                        </option>
                                        <option value="IN_PROGRESS"
                                            <%= "IN_PROGRESS".equals(r.getStatus())
                                                ? "selected" : "" %>>
                                            In Progress
                                        </option>
                                        <option value="APPROVED"
                                            <%= "APPROVED".equals(r.getStatus())
                                                ? "selected" : "" %>>
                                            Approved
                                        </option>
                                        <option value="REJECTED"
                                            <%= "REJECTED".equals(r.getStatus())
                                                ? "selected" : "" %>>
                                            Rejected
                                        </option>
                                    </select>

                                    <label class="form-label">Admin remark</label>
                                    <textarea name="adminRemark"
                                              class="form-control mb-2"
                                              rows="2" maxlength="1000"
                                              required><%= r.getAdminRemark() == null
                                                  ? "" : r.getAdminRemark() %></textarea>

                                    <button type="submit"
                                            class="btn btn-primary btn-sm w-100">
                                        Save Response
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>

        <% } %>
    </section>

</main>
</body>
</html>