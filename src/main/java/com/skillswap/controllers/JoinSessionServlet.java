package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.User;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/JoinSessionServlet")
public class JoinSessionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int sessionId = Integer.parseInt(request.getParameter("session_id"));

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT IGNORE INTO session_participants (session_id, user_id) VALUES (?, ?)"
            );
            ps.setInt(1, sessionId);
            ps.setInt(2, user.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("group_sessions.jsp");
    }
}
	