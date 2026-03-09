package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class SkillRequestServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int fromUserId = (int) request.getSession().getAttribute("userId");
        int toUserId = Integer.parseInt(request.getParameter("toUserId"));
        String skillRequested = request.getParameter("skillRequested");

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO skill_requests (from_user_id, to_user_id, skill_requested) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, fromUserId);
            stmt.setInt(2, toUserId);
            stmt.setString(3, skillRequested);
            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("PeerMatchServlet");
    }
}
