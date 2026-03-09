package com.skillswap.controllers;

import com.skillswap.models.User;
import com.skillswap.models.DBUtil;

import javax.servlet.annotation.MultipartConfig;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 5 * 1024 * 1024)
public class ProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password").trim().isEmpty() ? user.getPassword() : req.getParameter("password");
        String role = user.getRole();
        String bio = user.getBio();

        // Handle profile image
        Part filePart = req.getPart("profilePic");
        String fileName = filePart.getSubmittedFileName();
        String filePath = user.getProfilePic(); // keep existing if no new image uploaded

        if (fileName != null && !fileName.isEmpty()) {
            String uploadPath = getServletContext().getRealPath("/") + "profile_uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            long timestamp = System.currentTimeMillis();
            String savedFileName = timestamp + "_" + fileName;
            filePath = "profile_uploads/" + savedFileName;
            filePart.write(uploadPath + "/" + savedFileName);
        }

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE users SET name=?, email=?, password=?, bio=?, profile_pic=?, role=? WHERE id=?"
            );
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, bio);
            ps.setString(5, filePath);
            ps.setString(6, role);
            ps.setInt(7, user.getId());

            int updated = ps.executeUpdate();
            if (updated > 0) {
                // Update session user object
                user.setName(name);
                user.setEmail(email);
                user.setPassword(password);
                user.setProfilePic(filePath);
                session.setAttribute("user", user);
            }

            res.sendRedirect("dashboard.jsp");
        } catch (Exception e) {
            throw new ServletException("DB error", e);
        }
    }
}
