<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.skillswap.models.DBUtil" %>
<%@ page session="true" %>
<%
    int quizId = Integer.parseInt(request.getParameter("quizId"));
%>
<!DOCTYPE html>
<html>
<head>
    <title>Assign Quiz</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow rounded-4">
        <div class="card-header bg-secondary text-white">
            <h4 class="mb-0">Assign Quiz to Peers</h4>
        </div>
        <div class="card-body">
            <form action="AssignQuizServlet" method="post">
                <input type="hidden" name="quizId" value="<%= quizId %>">
                <div class="form-group mb-4">
                    <label>Select Peers</label>
                    <div class="form-check">
                    <%
                        try (Connection conn = DBUtil.getConnection()) {
                            PreparedStatement ps = conn.prepareStatement("SELECT id, name FROM users");
                            ResultSet rs = ps.executeQuery();
                            while (rs.next()) {
                    %>
                        <input class="form-check-input" type="checkbox" name="userIds" value="<%= rs.getInt("id") %>">
                        <%= rs.getString("name") %><br>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                    </div>
                </div>
                <button type="submit" class="btn btn-success">Assign Quiz</button>
                <a href="quizzes.jsp" class="btn btn-outline-secondary ms-2">Back</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>
