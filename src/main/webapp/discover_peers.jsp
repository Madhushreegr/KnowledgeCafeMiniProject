<%@ page import="java.util.*" %>
<%@ include file="header.jsp" %>
<%
    List<Map<String, String>> peers = (List<Map<String, String>>) request.getAttribute("peers");
    String successMsg = (String) request.getAttribute("success");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Discover Peers - SkillSwap</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f4f9ff;
            font-family: 'Segoe UI', sans-serif;
        }
        .container {
            max-width: 800px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        .table thead {
            background-color: #e3f2fd;
        }
    </style>
</head>
<body>

<div class="container">
    <h3 class="text-center text-primary mb-4">Discover Peers</h3>

    <% if (successMsg != null) { %>
        <div class="alert alert-success text-center"><%= successMsg %></div>
    <% } %>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Peer Name</th>
                <th>Skill</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <% if (peers == null || peers.isEmpty()) { %>
            <tr><td colspan="3" class="text-center text-muted">No peers available</td></tr>
        <% } else {
            for (Map<String, String> peer : peers) { %>
                <tr>
                    <td><%= peer.get("name") %></td>
                    <td><%= peer.get("skill") %></td>
                    <td>
                        <form action="SkillRequestServlet" method="post" class="d-inline">
                            <input type="hidden" name="toUserId" value="<%= peer.get("id") %>">
                            <input type="hidden" name="skillRequested" value="<%= peer.get("skill") %>">
                            <button type="submit" class="btn btn-success btn-sm">Request</button>
                        </form>
                    </td>
                </tr>
        <%  } } %>
        </tbody>
    </table>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
