<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
    List<Map<String, String>> assignedQuizzes = (List<Map<String, String>>) request.getAttribute("assignedQuizzes");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Assigned Quizzes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h3 class="text-primary mb-4">📥 Quizzes Assigned to You</h3>

    <div class="card shadow rounded-4">
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Title</th>
                        <th>Assigned On</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int count = 1;
                    if (assignedQuizzes != null && !assignedQuizzes.isEmpty()) {
                        for (Map<String, String> quiz : assignedQuizzes) {
                %>
                    <tr>
                        <td><%= count++ %></td>
                        <td><%= quiz.get("title") %></td>
                        <td><%= quiz.get("created_at") %></td>
                        <td>
                            <a href="QuizAttemptServlet?quizId=<%= quiz.get("id") %>" class="btn btn-sm btn-outline-primary">Take Quiz</a>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="4" class="text-center">No quizzes assigned yet.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
