package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.VideoLesson;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/videoLessons")
public class VideoListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        List<VideoLesson> videos = new ArrayList<>();
        HttpSession session = request.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String type = request.getParameter("type");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try (Connection conn = DBUtil.getConnection()) {
            String sql;
            PreparedStatement stmt;

            if ("my".equals(type)) {
                sql = "SELECT * FROM video_lessons WHERE user_id=? ORDER BY upload_date DESC";
                stmt = conn.prepareStatement(sql);
                stmt.setInt(1, userId);
            } else if ("peer".equals(type)) {
                sql = "SELECT * FROM video_lessons WHERE user_id!=? ORDER BY upload_date DESC";
                stmt = conn.prepareStatement(sql);
                stmt.setInt(1, userId);
            } else {
                sql = "SELECT * FROM video_lessons ORDER BY upload_date DESC";
                stmt = conn.prepareStatement(sql);
            }

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                VideoLesson v = new VideoLesson();
                v.setId(rs.getInt("id"));
                v.setUserId(rs.getInt("user_id"));
                v.setTitle(rs.getString("title"));
                v.setFilename(rs.getString("filename"));
                v.setUploadDate(rs.getString("upload_date"));
                videos.add(v);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("videos", videos);
        request.getRequestDispatcher("video_lessons.jsp").forward(request, response);
    }
}
