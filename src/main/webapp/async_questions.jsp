<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*, com.skillswap.models.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String, Object>> questions = new ArrayList<>();

    try (Connection conn = com.skillswap.models.DBUtil.getConnection()) {
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT q.id, q.question_text, q.created_at, u.name FROM questions q JOIN users u ON q.user_id = u.id ORDER BY q.created_at DESC");

        while (rs.next()) {
            Map<String, Object> q = new HashMap<>();
            q.put("id", rs.getInt("id"));
            q.put("text", rs.getString("question_text"));
            q.put("user", rs.getString("name"));
            q.put("created", rs.getTimestamp("created_at"));
            List<Map<String, String>> answers = new ArrayList<>();

            PreparedStatement ansStmt = conn.prepareStatement("SELECT a.answer_text, a.created_at, u.name FROM answers a JOIN users u ON a.user_id = u.id WHERE question_id = ? ORDER BY a.created_at");
            ansStmt.setInt(1, rs.getInt("id"));
            ResultSet ansRs = ansStmt.executeQuery();
            while (ansRs.next()) {
                Map<String, String> ans = new HashMap<>();
                ans.put("text", ansRs.getString("answer_text"));
                ans.put("user", ansRs.getString("name"));
                ans.put("created", ansRs.getTimestamp("created_at").toString());
                answers.add(ans);
            }
            ansRs.close(); ansStmt.close();
            q.put("answers", answers);

            questions.add(q);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Async Q&A</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h3 class="text-center text-primary mb-4">💬 Ask a Question</h3>

    <form action="AskQuestionServlet" method="post" class="mb-4 shadow p-3 bg-white rounded">
        <div class="mb-3">
            <textarea name="question" class="form-control" placeholder="Type your question..." required></textarea>
        </div>
        <button type="submit" class="btn btn-primary w-100">Submit Question</button>
    </form>

    <h4 class="text-success mb-3">📝 Questions & Answers</h4>

    <div class="accordion" id="qaAccordion">
        <% int i = 0;
        for (Map<String, Object> q : questions) { %>
            <div class="accordion-item mb-2">
                <h2 class="accordion-header" id="heading<%= i %>">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapse<%= i %>">
                        <strong><%= q.get("text") %></strong> — <small>by <%= q.get("user") %></small>
                    </button>
                </h2>
                <div id="collapse<%= i %>" class="accordion-collapse collapse" data-bs-parent="#qaAccordion">
                    <div class="accordion-body">
                        <% List<Map<String, String>> ansList = (List<Map<String, String>>) q.get("answers"); %>
                        <% if (ansList.isEmpty()) { %>
                            <p class="text-muted">No answers yet.</p>
                        <% } else { %>
                            <ul class="list-group mb-3">
                                <% for (Map<String, String> ans : ansList) { %>
                                    <li class="list-group-item">
                                        <strong><%= ans.get("user") %></strong>: <%= ans.get("text") %> <br/>
                                        <small class="text-muted">on <%= ans.get("created") %></small>
                                    </li>
                                <% } %>
                            </ul>
                        <% } %>

                        <!-- Answer Form -->
                        <form action="AnswerServlet" method="post">
                            <input type="hidden" name="questionId" value="<%= q.get("id") %>" />
                            <div class="input-group">
                                <input type="text" name="answer" class="form-control" placeholder="Your answer..." required />
                                <button type="submit" class="btn btn-success">Post</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        <% i++; } %>
    </div>

    <div class="mt-4 text-center">
        <a href="dashboard.jsp" class="btn btn-secondary">← Back to Dashboard</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
