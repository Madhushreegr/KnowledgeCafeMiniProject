package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/ViewRatingsServlet")
public class ViewRatingsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, java.io.IOException {
        int sessionId = Integer.parseInt(req.getParameter("session_id"));
        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT r.rating, r.comment, u.name FROM session_ratings r JOIN users u ON r.user_id = u.id WHERE r.session_id = ?");
            ps.setInt(1, sessionId);
            ResultSet rs = ps.executeQuery();

            boolean hasRatings = false;
            while (rs.next()) {
                hasRatings = true;
                out.println("<div class='mb-3 border-bottom pb-2'>");
                out.println("<strong>" + rs.getString("name") + "</strong> rated <span class='text-warning'>" + rs.getInt("rating") + "/5</span><br/>");
                out.println("<em>" + rs.getString("comment") + "</em>");
                out.println("</div>");
            }
            if (!hasRatings) {
                out.println("<p class='text-muted'>No ratings yet.</p>");
            }

            rs.close(); ps.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<p class='text-danger'>Error loading ratings.</p>");
        }
    }
}
