package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/deleteVideo")
public class DeleteVideoServlet extends HttpServlet {
    private static final String VIDEO_STORAGE_PATH = "D:/SkillSwapVideos/";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (Integer) session.getAttribute("userId");
        int videoId = Integer.parseInt(request.getParameter("id"));
        String filename = request.getParameter("filename");

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT user_id FROM video_lessons WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, videoId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next() && rs.getInt("user_id") == userId) {
                PreparedStatement delStmt = conn.prepareStatement("DELETE FROM video_lessons WHERE id=?");
                delStmt.setInt(1, videoId);
                delStmt.executeUpdate();

                File file = new File(VIDEO_STORAGE_PATH + filename);
                if (file.exists()) file.delete();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("videoLessons?type=my&success=deleted");
    }
}
