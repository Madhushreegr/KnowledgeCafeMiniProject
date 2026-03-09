<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.skillswap.models.QuizQuestion" %>
<%@ page session="true" %>
<%
    List<QuizQuestion> questions = (List<QuizQuestion>) request.getAttribute("questions");
    Integer quizId = (Integer) request.getAttribute("quizId");

    if (quizId == null || questions == null) {
        response.sendRedirect("assigned_quizzes.jsp?error=noquiz");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Attempt Quiz</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <form action="QuizSubmitServlet" method="post">
        <input type="hidden" name="quizId" value="<%= quizId %>" />
        <div class="card shadow rounded-4">
            <div class="card-header bg-warning">
                <h4 class="mb-0">📝 Quiz Attempt</h4>
            </div>
            <div class="card-body">
                <%
                    int i = 1;
                    for (QuizQuestion q : questions) {
                %>
                    <div class="mb-4">
                        <strong>Q<%= i++ %>: <%= q.getQuestionText() %></strong><br>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="q_<%= q.getId() %>" value="A" required>
                            <label class="form-check-label"><%= q.getOptionA() %></label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="q_<%= q.getId() %>" value="B">
                            <label class="form-check-label"><%= q.getOptionB() %></label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="q_<%= q.getId() %>" value="C">
                            <label class="form-check-label"><%= q.getOptionC() %></label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="q_<%= q.getId() %>" value="D">
                            <label class="form-check-label"><%= q.getOptionD() %></label>
                        </div>
                    </div>
                <%
                    }
                %>
                <button type="submit" class="btn btn-primary">Submit Quiz</button>
                <a href="assigned_quizzes.jsp" class="btn btn-outline-secondary ms-2">Back</a>
            </div>
        </div>
    </form>
</div>
</body>
</html>
