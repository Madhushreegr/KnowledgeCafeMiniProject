package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/AssignedQuizServlet")
public class AssignedQuizServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Integer userId = (Integer) request.getSession().getAttribute("userId");
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, String>> assignedQuizzes = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT q.id, q.title, q.created_at " +
                         "FROM quizzes q JOIN quiz_assignments qa ON q.id = qa.quiz_id " +
                         "WHERE qa.user_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> quiz = new HashMap<>();
                quiz.put("id", String.valueOf(rs.getInt("id")));
                quiz.put("title", rs.getString("title"));
                quiz.put("created_at", rs.getString("created_at"));
                assignedQuizzes.add(quiz);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("assignedQuizzes", assignedQuizzes);
        request.getRequestDispatcher("assigned_quizzes.jsp").forward(request, response);
    }
}
