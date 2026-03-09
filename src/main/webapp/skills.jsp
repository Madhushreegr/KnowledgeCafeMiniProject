<%@ page import="java.sql.*, java.util.*, com.skillswap.models.DBUtil" %>
<%@ include file="header.jsp" %>
<%@ page session="true" %>
<%
    int userId = (int) session.getAttribute("userId");
    List<Map<String, String>> mySkills = new ArrayList<>();

    try (Connection conn = DBUtil.getConnection()) {
        String sql = "SELECT * FROM skills WHERE user_id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, userId);
        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            Map<String, String> skill = new HashMap<>();
            skill.put("id", rs.getString("id"));
            skill.put("name", rs.getString("skill_name"));
            skill.put("description", rs.getString("description"));
            mySkills.add(skill);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Skills - SkillSwap</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f4f9ff;
            font-family: 'Segoe UI', sans-serif;
        }
        .skills-container {
            max-width: 800px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        .form-control, .btn {
            border-radius: 10px;
        }
        .table thead {
            background-color: #e3f2fd;
        }
    </style>
</head>
<body>

<div class="skills-container">
    <h3 class="text-center text-primary mb-4">Manage Your Skills</h3>

    <form action="SkillServlet" method="post" class="mb-4">
        <div class="mb-3">
            <input type="text" name="skill" class="form-control" placeholder="Enter a skill you offer" required>
        </div>
        <div class="mb-3">
            <textarea name="description" class="form-control" placeholder="Short description about your skill" rows="3" required></textarea>
        </div>
        <div class="text-end">
            <button type="submit" class="btn btn-primary">Add Skill</button>
        </div>
    </form>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Skill</th>
                <th>Description</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% if (mySkills.isEmpty()) { %>
                <tr>
                    <td colspan="3" class="text-center text-muted">No skills added yet.</td>
                </tr>
            <% } else {
                for (Map<String, String> s : mySkills) { %>
                    <tr>
                        <td><%= s.get("name") %></td>
                        <td><%= s.get("description") %></td>
                        <td>
                            <a href="SkillServlet?id=<%= s.get("id") %>" class="btn btn-danger btn-sm">Delete</a>
                        </td>
                    </tr>
            <% } } %>
        </tbody>
    </table>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
