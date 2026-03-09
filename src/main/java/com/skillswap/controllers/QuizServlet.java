package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/QuizServlet") // ✅ This maps the servlet to the URL
public class QuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        HttpSession session = request.getSession();
        Integer creatorId = (Integer) session.getAttribute("userId");

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO quizzes (title, creator_id) VALUES (?, ?)", Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, title);
            ps.setInt(2, creatorId);
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                int quizId = rs.getInt(1);
                session.setAttribute("quizId", quizId);
                response.sendRedirect("add_questions.jsp");
            } else {
                response.sendRedirect("create_quiz.jsp?error=insert");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("create_quiz.jsp?error=exception");
        }
    }
}
