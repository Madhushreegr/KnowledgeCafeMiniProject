<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    Map<String, Integer> userScores = (Map<String, Integer>) request.getAttribute("userScores");
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Quiz Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow rounded-4">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Peer Quiz Scores</h4>
        </div>
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>Name</th>
                        <th>Score</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Map.Entry<String, Integer> entry : userScores.entrySet()) {
                    %>
                        <tr>
                            <td><%= entry.getKey() %></td>
                            <td><%= entry.getValue() %></td>
                        </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            <a href="quizzes.jsp" class="btn btn-secondary">Back</a>
        </div>
    </div>
</div>

</body>
</html>
