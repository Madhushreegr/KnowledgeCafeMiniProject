package com.skillswap.controllers;

import com.skillswap.models.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/ViewQuizServlet")
public class ViewQuizServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int quizId = Integer.parseInt(request.getParameter("quizId"));
        Map<String, Integer> userScores = new HashMap<>();

        try (Connection conn = DBUtil.getConnection()) {
            String query = "SELECT u.name, COUNT(CASE WHEN qa.is_correct = true THEN 1 END) AS score " +
                           "FROM quiz_attempts qa JOIN users u ON qa.user_id = u.id " +
                           "WHERE qa.quiz_id = ? GROUP BY u.name";

            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, quizId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                userScores.put(rs.getString("name"), rs.getInt("score"));
            }

            request.setAttribute("userScores", userScores);
            request.getRequestDispatcher("view_results.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("quizzes.jsp?error=result");
        }
    }
}
