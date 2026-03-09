package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.User;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AnswerServlet")
public class AnswerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int questionId = Integer.parseInt(req.getParameter("questionId"));
        String answerText = req.getParameter("answer");

        try (Connection conn = DBUtil.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO answers (question_id, user_id, answer_text) VALUES (?, ?, ?)");
            ps.setInt(1, questionId);
            ps.setInt(2, user.getId());
            ps.setString(3, answerText);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("async_questions.jsp");
    }
}
