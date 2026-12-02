
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.Model.CustomerRequest" %>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Customer Requests | Bankora</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/customer-requests.css">
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/CustomerDashboardController">
            BANKORA
        </a>

        <button class="navbar-toggler bg-light" type="button"
                data-bs-toggle="collapse" data-bs-target="#customerNav"
                aria-controls="customerNav" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="customerNav">
            <div class="navbar-nav ms-auto">
                <a class="nav-link"
                   href="${pageContext.request.contextPath}/CustomerDashboardController">
                    Dashboard
                </a>
                <a class="nav-link"
                   href="${pageContext.request.contextPath}/CustomerProfileController">
                    My Profile
                </a>
                <a class="nav-link"
                   href="${pageContext.request.contextPath}/AccountController">
                    My Account
                </a>
                <a class="nav-link active"
                   href="${pageContext.request.contextPath}/CustomerRequestController">
                    My Requests
                </a>
                <a class="nav-link"
                   href="${pageContext.request.contextPath}/LogoutController">
                    Logout
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container py-4">

    <h2 class="page-title mb-2">Customer Support</h2>
    <p class="text-secondary mb-4">
        Submit a request and track its status from your Bankora account.
    </p>

    <c:if test="${param.result == 'success'}">
        <div class="alert alert-success">
            Your request was submitted successfully.
        </div>
    </c:if>

    <c:if test="${param.result == 'failed'}">
        <div class="alert alert-danger">
            Unable to submit your request. Please check the details and try again.
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <div class="card mb-4">
        <div class="card-body p-4">
            <h5 class="mb-3">Submit a New Request</h5>

            <form action="${pageContext.request.contextPath}/CustomerRequestController"
                  method="post">

                <div class="mb-3">
                    <label for="requestType" class="form-label">
                        Request Type
                    </label>

                    <select class="form-select" id="requestType"
                            name="requestType" required>
                        <option value="">Select request type</option>
                        <option value="ACCOUNT_ISSUE">Account Issue</option>
                        <option value="PROFILE_UPDATE">Profile Update</option>
                        <option value="TRANSACTION_ENQUIRY">
                            Transaction Enquiry
                        </option>
                        <option value="OTHER">Other</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label for="requestDetails" class="form-label">
                        Request Details
                    </label>

                    <textarea class="form-control" id="requestDetails"
                              name="requestDetails" rows="4"
                              maxlength="1000" required
                              placeholder="Explain your issue or request..."></textarea>

                    <div class="form-text">
                        Maximum 1000 characters.
                    </div>
                </div>

                <button type="submit" class="btn btn-bankora">
                    Submit Request
                </button>
            </form>
        </div>
    </div>

    <div class="card">
        <div class="card-body p-4">
            <h5 class="mb-3">My Request History</h5>

            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>Request ID</th>
                            <th>Request Type</th>
                            <th>Details</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Admin Remark</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:choose>
                            <c:when test="${empty requests}">
                                <tr>
                                    <td colspan="6" class="text-center text-secondary">
                                        No requests found. Submit your first request above.
                                    </td>
                                </tr>
                            </c:when>

                            <c:otherwise>
                                <c:forEach var="r" items="${requests}">
                                    <tr>
                                        <td><c:out value="${r.requestId}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${r.requestType == 'ACCOUNT_ISSUE'}">
                                                    Account Issue
                                                </c:when>
                                                <c:when test="${r.requestType == 'PROFILE_UPDATE'}">
                                                    Profile Update
                                                </c:when>
                                                <c:when test="${r.requestType == 'TRANSACTION_ENQUIRY'}">
                                                    Transaction Enquiry
                                                </c:when>
                                                <c:otherwise>Other</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:out value="${r.requestDetails}"/>
                                        </td>
                                        <td>
                                            <c:out value="${r.requestDate}"/>
                                        </td>
                                        <td>
                                            <span class="status">
                                                <c:out value="${r.status}"/>
                                            </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty r.adminRemark}">
                                                    <c:out value="${r.adminRemark}"/>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-secondary">No response yet</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div>

<footer>
    &copy; Bankora Banking System
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
