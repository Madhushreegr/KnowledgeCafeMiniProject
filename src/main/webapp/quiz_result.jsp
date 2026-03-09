<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    int score = (Integer) request.getAttribute("score");
    int total = (Integer) request.getAttribute("total");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Result</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5 text-center">
    <div class="card shadow p-4 rounded-4 bg-success text-white">
        <h2 class="mb-3">Quiz Completed!</h2>
        <h4>Your Score: <strong><%= score %></strong> / <%= total %></h4>
        <a href="dashboard.jsp" class="btn btn-light mt-3">Back to Dashboard</a>
    </div>
</div>

</body>
</html>
