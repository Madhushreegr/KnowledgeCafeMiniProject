package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.QuizQuestion;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/QuizAttemptServlet")
public class QuizAttemptServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String quizIdParam = request.getParameter("quizId");

        if (quizIdParam == null) {
            response.sendRedirect("assigned_quizzes.jsp?error=missingQuizId");
            return;
        }

        try {
            int quizId = Integer.parseInt(quizIdParam);
            List<QuizQuestion> questions = new ArrayList<>();

            try (Connection conn = DBUtil.getConnection()) {
                PreparedStatement ps = conn.prepareStatement("SELECT * FROM quiz_questions WHERE quiz_id = ?");
                ps.setInt(1, quizId);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    QuizQuestion q = new QuizQuestion();
                    q.setId(rs.getInt("id"));
                    q.setQuizId(rs.getInt("quiz_id"));
                    q.setQuestionText(rs.getString("question_text"));
                    q.setOptionA(rs.getString("option_a"));
                    q.setOptionB(rs.getString("option_b"));
                    q.setOptionC(rs.getString("option_c"));
                    q.setOptionD(rs.getString("option_d"));
                    q.setCorrectOption(rs.getString("correct_option"));
                    questions.add(q);
                }

                if (questions.isEmpty()) {
                    response.sendRedirect("assigned_quizzes.jsp?error=noQuestions");
                } else {
                    request.setAttribute("quizId", quizId);
                    request.setAttribute("questions", questions);
                    request.getRequestDispatcher("attempt_quiz.jsp").forward(request, response);
                }

            } catch (SQLException e) {
                e.printStackTrace();
                response.sendRedirect("assigned_quizzes.jsp?error=dbError");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("assigned_quizzes.jsp?error=invalidQuizId");
        }
    }
}
