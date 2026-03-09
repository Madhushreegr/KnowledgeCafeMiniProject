<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.skillswap.models.DBUtil" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Quizzes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <!-- Title and Actions -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="text-primary">📚 My Quizzes</h3>
        <div>
            <a href="dashboard.jsp" class="btn btn-outline-secondary me-2">← Back to Dashboard</a>
            <a href="create_quiz.jsp" class="btn btn-success">+ Create New Quiz</a>
        </div>
    </div>

    <!-- New Buttons for Assigned Quizzes and Scores -->
    <div class="mb-4">
        <a href="AssignedQuizServlet" class="btn btn-outline-info me-2">📝 View Assigned Quizzes</a>
        <a href="ViewMyScoresServlet" class="btn btn-outline-warning">📊 My Quiz Scores</a>
    </div>

    <!-- Quiz List Table -->
    <div class="card shadow rounded-4">
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Title</th>
                        <th>Created On</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try (Connection conn = DBUtil.getConnection()) {
                        PreparedStatement ps = conn.prepareStatement("SELECT * FROM quizzes WHERE creator_id = ?");
                        ps.setInt(1, userId);
                        ResultSet rs = ps.executeQuery();
                        int count = 1;
                        while (rs.next()) {
                            int quizId = rs.getInt("id");
                %>
                    <tr>
                        <td><%= count++ %></td>
                        <td><%= rs.getString("title") %></td>
                        <td><%= rs.getTimestamp("created_at") %></td>
                        <td>
                            <a href="view_questions.jsp?quizId=<%= quizId %>" class="btn btn-sm btn-outline-primary">View</a>
                            <a href="assign_quiz.jsp?quizId=<%= quizId %>" class="btn btn-sm btn-outline-success">Assign</a>
                            <a href="ViewQuizServlet?quizId=<%= quizId %>" class="btn btn-sm btn-outline-dark">Results</a>
                        </td>
                    </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                %>
                    <tr><td colspan="4">Error loading quizzes.</td></tr>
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
