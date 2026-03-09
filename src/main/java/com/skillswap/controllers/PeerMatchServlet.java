package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class PeerMatchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = (int) request.getSession().getAttribute("userId");
        List<Map<String, String>> peers = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT u.id, u.name, s.skill_name FROM users u JOIN skills s ON u.id = s.user_id WHERE u.id != ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, String> peer = new HashMap<>();
                peer.put("id", rs.getString("id"));
                peer.put("name", rs.getString("name"));
                peer.put("skill", rs.getString("skill_name"));
                peers.add(peer);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("peers", peers);

        // ✅ Forward success message (if available)
        String success = request.getParameter("success");
        if (success != null) {
            request.setAttribute("success", success);
        }

        request.getRequestDispatcher("discover_peers.jsp").forward(request, response);
    }
}
