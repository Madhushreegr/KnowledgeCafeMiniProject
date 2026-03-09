package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/AssignQuizServlet")
public class AssignQuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int quizId = Integer.parseInt(request.getParameter("quizId"));
        String[] userIds = request.getParameterValues("userIds");

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO quiz_assignments (quiz_id, user_id) VALUES (?, ?)");

            for (String userId : userIds) {
                ps.setInt(1, quizId);
                ps.setInt(2, Integer.parseInt(userId));
                ps.addBatch();
            }
            ps.executeBatch();

            response.sendRedirect("quizzes.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assign_quiz.jsp?quizId=" + quizId + "&error=true");
        }
    }
}
