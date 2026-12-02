package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.Model.CustomerRequest;
import com.utily.DbConnection;

public class CustomerRequestDao {

    private Connection con;
    DbConnection db=new DbConnection();

 

    public boolean createRequest(CustomerRequest request)
            throws SQLException {

        String sql =
            "INSERT INTO customer_requests " +
            "(user_id, request_type, request_details, status) " +
            "VALUES (?, ?, ?, 'PENDING')";

        try (Connection con = db.getconnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, request.getUserId());
            ps.setString(2, request.getRequestType());
            ps.setString(3, request.getRequestDetails());

            return ps.executeUpdate() == 1;
        }
    }

    // Customer sees only their own requests.
    public List<CustomerRequest> getRequestsByUserId(int userId)
            throws SQLException {

        List<CustomerRequest> list = new ArrayList<>();

        String sql =
            "SELECT request_id, user_id, request_type, request_details, " +
            "request_date, status, admin_remark " +
            "FROM customer_requests WHERE user_id = ? " +
            "ORDER BY request_date DESC, request_id DESC";

        try (Connection con =db.getconnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CustomerRequest r = new CustomerRequest();

                    r.setRequestId(rs.getInt("request_id"));
                    r.setUserId(rs.getInt("user_id"));
                    r.setRequestType(rs.getString("request_type"));
                    r.setRequestDetails(rs.getString("request_details"));
                    r.setRequestDate(
                        rs.getString("request_date"));
                    r.setStatus(rs.getString("status"));
                    r.setAdminRemark(rs.getString("admin_remark"));

                    list.add(r);
                }
            }
        }

        return list;
    }

    // Admin sees all requests and the customer who submitted each one.
    public List<CustomerRequest> getAllRequests() throws SQLException {

        List<CustomerRequest> list = new ArrayList<>();

        String sql =
            "SELECT r.request_id, r.user_id, u.fullname, u.email, " +
            "r.request_type, r.request_details, r.request_date, " +
            "r.status, r.admin_remark " +
            "FROM customer_requests r " +
            "JOIN users u ON r.user_id = u.user_id " +
            "ORDER BY r.request_date DESC, r.request_id DESC";

        try (Connection con = db.getconnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                CustomerRequest r = new CustomerRequest();

                r.setRequestId(rs.getInt("request_id"));
                r.setUserId(rs.getInt("user_id"));
                r.setCustomerName(rs.getString("fullname"));
                r.setCustomerEmail(rs.getString("email"));
                r.setRequestType(rs.getString("request_type"));
                r.setRequestDetails(rs.getString("request_details"));
                r.setRequestDate(rs.getString("request_date"));
                r.setStatus(rs.getString("status"));
                r.setAdminRemark(rs.getString("admin_remark"));

                list.add(r);
            }
        }

        return list;
    }

    // Admin responds to a request.
    public boolean updateRequestStatus(
            int requestId, String status, String remark)
            throws SQLException {

        String sql =
            "UPDATE customer_requests " +
            "SET status = ?, admin_remark = ? " +
            "WHERE request_id = ?";

        try (Connection con = db.getconnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, remark);
            ps.setInt(3, requestId);

            return ps.executeUpdate() == 1;
        }
    }
}