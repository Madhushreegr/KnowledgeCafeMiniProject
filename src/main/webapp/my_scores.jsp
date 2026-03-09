<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.skillswap.models.QuizResult" %>
<%@ page session="true" %>
<%
    List<QuizResult> scores = (List<QuizResult>) request.getAttribute("scores");
%>
<!DOCTYPE html>
<html>
<head>
    <title>📊 My Quiz Scores</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="text-primary">📊 My Quiz Scores</h3>
        <a href="dashboard.jsp" class="btn btn-outline-secondary">← Back to Dashboard</a>
    </div>

    <div class="card shadow rounded-4">
        <div class="card-body">
            <%
                if (scores != null && !scores.isEmpty()) {
            %>
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Quiz Title</th>
                        <th>Score</th>
                        <th>Total Questions</th>
                        <th>Percentage</th>
                        <th>Attempted On</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int count = 1;
                    for (QuizResult result : scores) {
                        double percentage = (result.getTotal() > 0) ? 
                            ((double) result.getScore() / result.getTotal()) * 100 : 0;
                %>
                    <tr>
                        <td><%= count++ %></td>
                        <td><%= result.getQuizTitle() %></td>
                        <td><%= result.getScore() %></td>
                        <td><%= result.getTotal() %></td>
                        <td><%= String.format("%.2f", percentage) %>%</td>
                        <td><%= result.getAttemptedAt() %></td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
            <%
                } else {
            %>
                <div class="alert alert-info text-center mb-0">You haven’t attempted any quizzes yet.</div>
            <%
                }
            %>
        </div>
    </div>
</div>
</body>
</html>
