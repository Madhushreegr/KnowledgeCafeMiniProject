package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class ViewRequestServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        List<Map<String, String>> sent = new ArrayList<>();
        List<Map<String, String>> received = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            // Sent Requests
            String sentSQL = "SELECT u.name AS to_name, sr.skill_requested, sr.status, sr.request_date " +
                             "FROM skill_requests sr JOIN users u ON sr.to_user_id = u.id WHERE sr.from_user_id=?";
            PreparedStatement ps1 = conn.prepareStatement(sentSQL);
            ps1.setInt(1, userId);
            ResultSet rs1 = ps1.executeQuery();
            while (rs1.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("to", rs1.getString("to_name"));
                row.put("skill", rs1.getString("skill_requested"));
                row.put("status", rs1.getString("status"));
                row.put("date", rs1.getString("request_date"));
                sent.add(row);
            }

            // Received Requests
            String recvSQL = "SELECT sr.id, u.name AS from_name, sr.skill_requested, sr.status, sr.request_date " +
                             "FROM skill_requests sr JOIN users u ON sr.from_user_id = u.id WHERE sr.to_user_id=?";
            PreparedStatement ps2 = conn.prepareStatement(recvSQL);
            ps2.setInt(1, userId);
            ResultSet rs2 = ps2.executeQuery();
            while (rs2.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("id", rs2.getString("id"));
                row.put("from", rs2.getString("from_name"));
                row.put("skill", rs2.getString("skill_requested"));
                row.put("status", rs2.getString("status"));
                row.put("date", rs2.getString("request_date"));
                received.add(row);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("sent", sent);
        request.setAttribute("received", received);
        request.getRequestDispatcher("requests.jsp").forward(request, response);
    }
}
