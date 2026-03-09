package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/ResultViewServlet")
public class ResultViewServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int quizId = Integer.parseInt(req.getParameter("quizId"));
        Map<String, Integer> userScores = new LinkedHashMap<>();

        try (Connection conn = DBUtil.getConnection()) {
            // Get user names and their scores
            PreparedStatement ps = conn.prepareStatement(
                "SELECT u.name, SUM(CASE WHEN a.is_correct THEN 1 ELSE 0 END) AS score " +
                "FROM quiz_attempts a " +
                "JOIN users u ON a.user_id = u.id " +
                "WHERE a.quiz_id = ? " +
                "GROUP BY a.user_id"
            );
            ps.setInt(1, quizId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String name = rs.getString("name");
                int score = rs.getInt("score");
                userScores.put(name, score);
            }

            req.setAttribute("userScores", userScores);
            req.getRequestDispatcher("view_results.jsp").forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("error.jsp");
        }
    }
}
