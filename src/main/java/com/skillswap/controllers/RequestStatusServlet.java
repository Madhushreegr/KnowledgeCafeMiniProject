package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class RequestStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int requestId = Integer.parseInt(request.getParameter("requestId"));
        String action = request.getParameter("action"); // "accept" or "reject"

        String newStatus = "rejected";
        if ("accept".equalsIgnoreCase(action)) {
            newStatus = "accepted";
        }

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "UPDATE skill_requests SET status=? WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, newStatus);
            stmt.setInt(2, requestId);
            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("ViewRequestServlet");
    }
}
