package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.User;

import javax.servlet.annotation.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import java.nio.file.*;
import java.sql.*;

@WebServlet("/DocumentShareServlet")
@MultipartConfig
public class DocumentShareServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User sender = (User) session.getAttribute("user");
        if (sender == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int senderId = sender.getId();
        int receiverId = Integer.parseInt(request.getParameter("receiverId"));
        String title = request.getParameter("title");
        String link = request.getParameter("link");

        String filePath = null;
        Part filePart = request.getPart("file");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadDir = getServletContext().getRealPath("") + File.separator + "shared_docs";
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            filePath = "shared_docs/" + fileName;
            filePart.write(uploadDir + File.separator + fileName);
        }

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO shared_documents (sender_id, receiver_id, title, file_path, link) VALUES (?, ?, ?, ?, ?)"
            );
            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);
            ps.setString(3, title);
            ps.setString(4, filePath);
            ps.setString(5, link);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("shared_docs.jsp?status=success");
    }
}
