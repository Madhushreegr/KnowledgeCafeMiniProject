package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.*;
import java.sql.*;

@WebServlet("/uploadVideo")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 100,
    maxRequestSize = 1024 * 1024 * 120
)
public class VideoUploadServlet extends HttpServlet {
    private static final String VIDEO_STORAGE_PATH = "D:/SkillSwapVideos/";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String title = request.getParameter("title");
        Part filePart = request.getPart("videoFile");

        if (title == null || filePart == null) {
            response.sendRedirect("videoLessons?type=my");
            return;
        }

        String originalName = filePart.getSubmittedFileName();
        String safeName = System.currentTimeMillis() + "_" + originalName.replaceAll("[^a-zA-Z0-9\\.\\-]", "_");

        File dir = new File(VIDEO_STORAGE_PATH);
        if (!dir.exists()) dir.mkdirs();

        File savedFile = new File(dir, safeName);
        try (InputStream in = filePart.getInputStream();
             FileOutputStream out = new FileOutputStream(savedFile)) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = in.read(buffer)) != -1) {
                out.write(buffer, 0, bytesRead);
            }
        }

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO video_lessons (user_id, title, filename) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            stmt.setString(2, title);
            stmt.setString(3, safeName);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("videoLessons?type=my");
    }
}
