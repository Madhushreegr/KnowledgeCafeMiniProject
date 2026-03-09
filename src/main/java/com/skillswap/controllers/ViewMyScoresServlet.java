package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.QuizResult;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ViewMyScoresServlet")
public class ViewMyScoresServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<QuizResult> scores = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT qr.id, qr.quiz_id, qr.user_id, qr.score, qr.total, qr.attempted_at, q.title " +
                         "FROM quiz_results qr " +
                         "JOIN quizzes q ON qr.quiz_id = q.id " +
                         "WHERE qr.user_id = ? " +
                         "ORDER BY qr.attempted_at DESC";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                QuizResult result = new QuizResult();
                result.setId(rs.getInt("id"));
                result.setQuizId(rs.getInt("quiz_id"));
                result.setUserId(rs.getInt("user_id"));
                result.setScore(rs.getInt("score"));
                result.setTotal(rs.getInt("total"));
                result.setAttemptedAt(rs.getTimestamp("attempted_at").toLocalDateTime());
                result.setQuizTitle(rs.getString("title")); // ✅ Required field

                scores.add(result);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("scores", scores);
        request.getRequestDispatcher("my_scores.jsp").forward(request, response);
    }
}
