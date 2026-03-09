package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.User;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/RateSessionServlet")
public class RateSessionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int sessionId = Integer.parseInt(request.getParameter("session_id"));
        int rating = Integer.parseInt(request.getParameter("rating"));
        String comment = request.getParameter("comment");

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO session_ratings (session_id, user_id, rating, comment) VALUES (?, ?, ?, ?)"
            );
            ps.setInt(1, sessionId);
            ps.setInt(2, user.getId());
            ps.setInt(3, rating);
            ps.setString(4, comment);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("group_sessions.jsp");
    }
}
