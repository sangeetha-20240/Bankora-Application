
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.Model.User" %>
<%@ page import="com.Model.CustomerProfile" %>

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

    CustomerProfile profile =
        (CustomerProfile) request.getAttribute("profile");

    String fullname = user.getFullname() == null
        ? "" : user.getFullname();

    String email = user.getEmail() == null
        ? "" : user.getEmail();

    String mobile = "";
    String dob = "";
    String gender = "";
    String address = "";
    String city = "";
    String state = "";
    String pincode = "";

    if (profile != null) {
        mobile = profile.getMobile() == null ? "" : profile.getMobile();
        dob = profile.getDateOfBirth() == null ? "" : profile.getDateOfBirth();
        gender = profile.getGender() == null ? "" : profile.getGender();
        address = profile.getAddress() == null ? "" : profile.getAddress();
        city = profile.getCity() == null ? "" : profile.getCity();
        state = profile.getState() == null ? "" : profile.getState();
        pincode = profile.getPincode() == null ? "" : profile.getPincode();
    }

    String initial = fullname.trim().isEmpty()
        ? "C" : fullname.trim().substring(0, 1).toUpperCase();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>BANKORA | My Profile</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">
        <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/customer-dashboard.css">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/customer-profile.css">
        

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

        <a href="${pageContext.request.contextPath}/CustomerDashboardController">
            <i class="bi bi-grid-1x2-fill"></i> Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/CustomerProfileController"
           class="active">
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
           class="logout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>

    </div>
</aside>

<main class="main">

    <header class="topbar">

        <div class="page-title">
            <h4>My Profile</h4>
            <small>View and manage your personal information</small>
        </div>

        <div class="profile">
            <div class="profile-avatar"><%= initial %></div>

            <div class="profile-info">
                <strong><%= fullname %></strong>
                <small>Customer</small>
            </div>
        </div>

    </header>

    <section class="content">

        <div class="profile-welcome">
            <div class="profile-avatar profile-large"><%= initial %></div>

            <div>
                <h3><%= fullname %></h3>
                <p>Customer Profile</p>
                <span class="profile-role">
                    <i class="bi bi-shield-check"></i> CUSTOMER
                </span>
            </div>
        </div>

        <% if ("success".equals(request.getParameter("message"))) { %>
            <div class="alert alert-success">
                Profile updated successfully.
            </div>
        <% } %>

        <% if ("error".equals(request.getParameter("message"))) { %>
            <div class="alert alert-danger">
                Unable to update your profile. Please try again.
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/CustomerProfileController"
              method="post">

            <div class="profile-section">

                <div class="profile-section-title">
                    <i class="bi bi-person-vcard"></i>
                    <div>
                        <h5>Personal Information</h5>
                        <p>Your basic account information</p>
                    </div>
                </div>

                <div class="row g-3">

                    <div class="col-12 col-md-6">
                        <label class="form-label">Full Name</label>
                        <input type="text" class="form-control"
                               value="<%= fullname %>" readonly>
                        <small class="field-note">
                            Managed through your registered user account.
                        </small>
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">Email Address</label>
                        <input type="email" class="form-control"
                               value="<%= email %>" readonly>
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">Mobile Number</label>
                        <input type="tel" name="mobile"
                               class="form-control"
                               value="<%= mobile %>"
                               maxlength="15"
                               placeholder="Enter mobile number">
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">Date of Birth</label>
                        <input type="date" name="date_of_birth"
                               class="form-control"
                               value="<%= dob %>">
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">Gender</label>
                        <select name="gender" class="form-select">
                            <option value="">Select gender</option>
                            <option value="Female"
                                <%= "Female".equalsIgnoreCase(gender)
                                    ? "selected" : "" %>>Female</option>
                            <option value="Male"
                                <%= "Male".equalsIgnoreCase(gender)
                                    ? "selected" : "" %>>Male</option>
                            <option value="Other"
                                <%= "Other".equalsIgnoreCase(gender)
                                    ? "selected" : "" %>>Other</option>
                        </select>
                    </div>

                </div>
            </div>

            <div class="profile-section">

                <div class="profile-section-title">
                    <i class="bi bi-geo-alt"></i>
                    <div>
                        <h5>Address Information</h5>
                        <p>Your current residential address</p>
                    </div>
                </div>

                <div class="row g-3">

                    <div class="col-12">
                        <label class="form-label">Address</label>
                        <textarea name="address" class="form-control"
                                  rows="3"
                                  placeholder="Enter your complete address"><%= address %></textarea>
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">City</label>
                        <input type="text" name="city"
                               class="form-control"
                               value="<%= city %>"
                               placeholder="Enter city">
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">State</label>
                        <input type="text" name="state"
                               class="form-control"
                               value="<%= state %>"
                               placeholder="Enter state">
                    </div>

                    <div class="col-12 col-md-6">
                        <label class="form-label">PIN Code</label>
                        <input type="text" name="pincode"
                               class="form-control"
                               value="<%= pincode %>"
                               maxlength="10"
                               placeholder="Enter PIN code">
                    </div>

                </div>
            </div>

            <div class="profile-actions">

                <a href="${pageContext.request.contextPath}/CustomerDashboardController"
                   class="btn btn-light border">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>

                <button type="reset" class="btn btn-light border">
                    Reset
                </button>

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-check2-circle"></i> Save Profile
                </button>

            </div>

        </form>

    </section>

</main>

</body>
</html>
