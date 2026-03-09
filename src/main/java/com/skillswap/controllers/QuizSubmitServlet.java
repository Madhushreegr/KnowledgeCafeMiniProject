package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/QuizSubmitServlet")
public class QuizSubmitServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (Integer) session.getAttribute("userId");
        int quizId = Integer.parseInt(request.getParameter("quizId"));

        int total = 0, correct = 0;

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM quiz_questions WHERE quiz_id = ?");
            ps.setInt(1, quizId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int questionId = rs.getInt("id");
                String correctOption = rs.getString("correct_option");
                String selected = request.getParameter("q_" + questionId);
                boolean isCorrect = selected != null && selected.equals(correctOption);

                if (selected != null) {
                    PreparedStatement insert = conn.prepareStatement(
                        "INSERT INTO quiz_attempts (user_id, quiz_id, question_id, selected_option, is_correct, attempted_at) VALUES (?, ?, ?, ?, ?, NOW())");
                    insert.setInt(1, userId);
                    insert.setInt(2, quizId);
                    insert.setInt(3, questionId);
                    insert.setString(4, selected);
                    insert.setBoolean(5, isCorrect);
                    insert.executeUpdate();

                    if (isCorrect) correct++;
                    total++;
                }
            }

            // ✅ INSERT INTO quiz_results
            PreparedStatement resultInsert = conn.prepareStatement(
                "INSERT INTO quiz_results (user_id, quiz_id, score, total, attempted_at) VALUES (?, ?, ?, ?, NOW())");
            resultInsert.setInt(1, userId);
            resultInsert.setInt(2, quizId);
            resultInsert.setInt(3, correct);
            resultInsert.setInt(4, total);
            resultInsert.executeUpdate();

            request.setAttribute("score", correct);
            request.setAttribute("total", total);
            request.getRequestDispatcher("quiz_result.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=submit");
        }
    }
}
