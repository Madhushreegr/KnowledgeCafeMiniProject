<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    Integer quizId = (Integer) session.getAttribute("quizId");
    if (quizId == null) {
        response.sendRedirect("create_quiz.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Questions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow rounded-4">
        <div class="card-header bg-info text-white">
            <h4 class="mb-0">Add Question to Quiz</h4>
        </div>
        <div class="card-body">
            <form action="QuizQuestionServlet" method="post">
                <input type="hidden" name="quizId" value="<%= quizId %>" />

                <div class="mb-3">
                    <label for="question" class="form-label">Question</label>
                    <textarea name="question" id="question" class="form-control" required rows="2"
                              placeholder="Enter the question text..."></textarea>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="optionA" class="form-label">Option A</label>
                        <input type="text" name="optionA" class="form-control" required />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="optionB" class="form-label">Option B</label>
                        <input type="text" name="optionB" class="form-control" required />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="optionC" class="form-label">Option C</label>
                        <input type="text" name="optionC" class="form-control" required />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="optionD" class="form-label">Option D</label>
                        <input type="text" name="optionD" class="form-control" required />
                    </div>
                </div>

                <div class="mb-3">
                    <label for="correctOption" class="form-label">Correct Option</label>
                    <select name="correctOption" class="form-select" required>
                        <option value="" disabled selected>Choose correct answer</option>
                        <option value="A">Option A</option>
                        <option value="B">Option B</option>
                        <option value="C">Option C</option>
                        <option value="D">Option D</option>
                    </select>
                </div>

                <button type="submit" class="btn btn-success">Add Another Question</button>
                <a href="view_questions.jsp?quizId=<%= quizId %>" class="btn btn-outline-primary ms-2">Finish & View Questions</a>
            </form>
        </div>
    </div>
</div>

</body>
</html>
