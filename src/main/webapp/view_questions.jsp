<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.skillswap.models.DBUtil" %>
<%@ page session="true" %>
<%
    int quizId = Integer.parseInt(request.getParameter("quizId"));
%>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Questions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow rounded-4">
        <div class="card-header bg-dark text-white">
            <h4 class="mb-0">Quiz Questions</h4>
        </div>
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Question</th>
                        <th>Correct Option</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try (Connection conn = DBUtil.getConnection()) {
                        PreparedStatement ps = conn.prepareStatement("SELECT * FROM quiz_questions WHERE quiz_id = ?");
                        ps.setInt(1, quizId);
                        ResultSet rs = ps.executeQuery();
                        int count = 1;
                        while (rs.next()) {
                %>
                    <tr>
                        <td><%= count++ %></td>
                        <td><%= rs.getString("question_text") %></td>
                        <td><%= rs.getString("correct_option") %></td>
                    </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                </tbody>
            </table>
            <a href="assign_quiz.jsp?quizId=<%= quizId %>" class="btn btn-primary">Assign Quiz to Peers</a>
        </div>
    </div>
</div>

</body>
</html>
