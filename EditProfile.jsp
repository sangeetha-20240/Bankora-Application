
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.Model.CustomerProfile"%>

<%
    CustomerProfile profile =
        (CustomerProfile) request.getAttribute("profile");

    if (profile == null) {
%>

<h3>Profile information is not available.</h3>

<%
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Profile - Bankora</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-header bg-primary text-white">

            <h2>Edit Profile</h2>

        </div>

        <div class="card-body">

            <form method="post"
      action="${pageContext.request.contextPath}/EditProfileController">

    <input type="hidden"
           name="user_id"
           value="<%= profile.getUserId() %>">

    <div class="mb-3">

        <label class="form-label">
            Full Name
        </label>

        <input type="text"
               name="fullname"
               class="form-control"
               value="<%= profile.getFullname() %>"
               required>

    </div>


                <div class="mb-3">

                    <label class="form-label">
                        Email
                    </label>

                    <input type="email"
                           class="form-control"
                           value="<%= profile.getEmail() %>"
                           readonly>

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        Mobile
                    </label>

                    <input type="text"
                           name="mobile"
                           class="form-control"
                           value="<%= profile.getMobile() == null ? "" : profile.getMobile() %>">

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        Date of Birth
                    </label>

                    <input type="date"
                           name="date_of_birth"
                           class="form-control"
                           value="<%= profile.getDateOfBirth() == null ? "" : profile.getDateOfBirth() %>">

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        Gender
                    </label>

                    <select name="gender" class="form-select">

                        <option value="">
                            Select Gender
                        </option>

                        <option value="Male"
                            <%= "Male".equals(profile.getGender()) ? "selected" : "" %>>
                            Male
                        </option>

                        <option value="Female"
                            <%= "Female".equals(profile.getGender()) ? "selected" : "" %>>
                            Female
                        </option>

                        <option value="Other"
                            <%= "Other".equals(profile.getGender()) ? "selected" : "" %>>
                            Other
                        </option>

                    </select>

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        Address
                    </label>

                    <textarea name="address"
                              class="form-control"
                              rows="3"><%= profile.getAddress() == null ? "" : profile.getAddress() %></textarea>

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        City
                    </label>

                    <input type="text"
                           name="city"
                           class="form-control"
                           value="<%= profile.getCity() == null ? "" : profile.getCity() %>">

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        State
                    </label>

                    <input type="text"
                           name="state"
                           class="form-control"
                           value="<%= profile.getState() == null ? "" : profile.getState() %>">

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        Pincode
                    </label>

                    <input type="text"
                           name="pincode"
                           class="form-control"
                           value="<%= profile.getPincode() == null ? "" : profile.getPincode() %>">

                </div>


                <button type="submit"
     			 class="btn btn-success">
    				Save Profile
				</button>

					<a href="<%= request.getContextPath() %>/CustomerProfileController"
   							class="btn btn-secondary">
    						Cancel
					</a>
                

            </form>

        </div>

    </div>

</div>

</body>
</html>
