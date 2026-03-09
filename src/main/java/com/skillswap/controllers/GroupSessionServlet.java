package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.User;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/GroupSessionServlet")
public class GroupSessionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String meetLink = request.getParameter("meet_link");
        String sessionDate = request.getParameter("session_date");

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO group_sessions (host_id, title, description, session_date, meet_link) VALUES (?, ?, ?, ?, ?)"
            );
            ps.setInt(1, user.getId());
            ps.setString(2, title);
            ps.setString(3, description);
            ps.setDate(4, Date.valueOf(sessionDate));
            ps.setString(5, meetLink);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("group_sessions.jsp");
    }
}
