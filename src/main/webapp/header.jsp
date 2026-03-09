<!-- File: WebContent/header.jsp -->
<%@ page session="true" %>
<%@ page import="com.skillswap.models.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SkillSwap</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar {
            background-color: #1976d2;
            padding: 10px 30px;
        }
        .nav-link {
            color: #ffffff !important;
            font-weight: 500;
            margin-right: 15px;
        }
        .nav-link:hover {
            color: #cfe9ff !important;
        }
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9fcff;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold text-white" href="dashboard.jsp">SkillSwap</a>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="skills.jsp">My Skills</a></li>
                <li class="nav-item"><a class="nav-link" href="PeerMatchServlet">Find Peers</a></li>
                <li class="nav-item"><a class="nav-link" href="ViewRequestServlet">Requests</a></li>
                <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>
