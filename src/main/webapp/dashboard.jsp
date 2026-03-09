<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.skillswap.models.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String profilePic = (user.getProfilePic() != null && !user.getProfilePic().isEmpty())
                        ? user.getProfilePic()
                        : "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SkillSwap Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: url('https://media.istockphoto.com/id/1322479796/photo/glowing-light-market-chart-of-business-glowing-stock-graph-or-investment-financial-data.jpg?s=612x612&w=0&k=20&c=XuaFYq_mwNOeI8F8bXKYOQbrT3vHYIyA7WIC8Wmbun8=') no-repeat center center fixed;
            background-size: cover;
            overflow-x: hidden;
        }

        body::before {
            content: "";
            position: fixed;
            inset: 0;
            background-color: rgba(255, 255, 255, 0.4);
            backdrop-filter: blur(6px);
            z-index: 0;
        }

        .navbar {
            background: linear-gradient(to right, #7f5af0, #3e92cc);
            padding: 4px 16px;
            min-height: 46px;
            line-height: 1.2;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
            width: 100%;
            margin: 0;
        }

        .navbar-brand img {
            height: 36px;
            width: 60px;
            border-radius: 50%;
            object-fit: cover;
            box-shadow: 0 0 6px rgba(255,255,255,0.2);
            animation: rotateLogo 6s linear infinite;
            transform-origin: center;
        }

        @keyframes rotateLogo {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .navbar .nav-link {
            color: #fef6e4 !important;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .navbar .nav-link:hover {
            color: #ffffff !important;
            text-shadow: 0 0 8px rgba(255, 255, 255, 0.4);
        }

        .dashboard-container {
            padding: 40px 20px;
            text-align: center;
            position: relative;
            z-index: 1;
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #3949ab;
            margin-bottom: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }

        .dashboard-container h2 {
            color: #1a237e;
            font-weight: 700;
        }

        .dashboard-container p {
            color: #2c3e50;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 28px;
            margin-top: 40px;
            padding: 0 20px;
        }

        .feature-card {
            background: rgba(255, 255, 255, 0.65);
            border-radius: 16px;
            padding: 20px;
            backdrop-filter: blur(8px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.3);
            text-align: left;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.2);
        }

        .feature-card h5 {
            font-size: 16px;
            font-weight: 600;
            color: #0b1e33;
        }

        .feature-card p {
            font-size: 14px;
            color: #374151;
        }

        .feature-card .btn {
            font-size: 14px;
            padding: 6px 12px;
            font-weight: 500;
            border-radius: 8px;
        }

        .icon {
            color: #3f51b5;
            margin-right: 6px;
        }

        footer {
            text-align: center;
            padding: 15px;
            font-size: 14px;
            color: #ffffff;
            background-color: rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(6px);
            position: relative;
            margin-top: 40px;
            z-index: 2;
            border-top: 1px solid rgba(255,255,255,0.2);
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="dashboard.jsp">
            <img src="<%= request.getContextPath() %>/images/logo.png" alt="SkillSwap Logo">
        </a>
        <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#navbarContent">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarContent">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="profile.jsp"><i class="bi bi-pencil-square"></i> Edit Profile</a></li>
                <li class="nav-item"><a class="nav-link" href="chat_select.jsp"><i class="bi bi-chat-dots"></i> Chat</a></li>
                <li class="nav-item"><a class="nav-link" href="video_lessons.jsp"><i class="bi bi-camera-reels"></i> Lessons</a></li>
                <li class="nav-item"><a class="nav-link" href="async_questions.jsp"><i class="bi bi-question-circle"></i> Q&A</a></li>
                <li class="nav-item"><a class="nav-link" href="quizzes.jsp"><i class="bi bi-journal-check"></i> Quizzes</a></li>
                <li class="nav-item"><a class="nav-link" href="group_sessions.jsp"><i class="bi bi-people-fill"></i> Groups</a></li>
                <li class="nav-item"><a class="nav-link" href="skills.jsp"><i class="bi bi-tools"></i> My Skills</a></li>
                <li class="nav-item"><a class="nav-link" href="PeerMatchServlet"><i class="bi bi-search-heart"></i> Find Peers</a></li>
                <li class="nav-item"><a class="nav-link" href="ViewRequestServlet"><i class="bi bi-inboxes"></i> My Requests</a></li>
                <li class="nav-item">
                <li class="nav-item"><a class="nav-link" href="shared_docs.jsp"><i class="bi bi-file-earmark-arrow-up"></i> Documents</a></li>  
                <li class="nav-item"><a class="nav-link" href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                
            </ul>
        </div>
    </div>
</nav>

<!-- Dashboard Content -->
<div class="dashboard-container">
    <img src="<%= profilePic %>" class="profile-avatar" alt="Profile Picture">
    <h2><i class="bi bi-person-circle icon"></i> Welcome, <%= user.getName() %>!</h2>
    <p>Email: <%= user.getEmail() %></p>
    <% if (user.getBio() != null && !user.getBio().isEmpty()) { %>
        <p><strong>Bio:</strong> <%= user.getBio() %></p>
    <% } %>

    <div class="card-grid">
        <!-- All Feature Cards -->
        <div class="feature-card">
            <h5><i class="bi bi-pencil-square icon"></i> Edit Profile</h5>
            <p>Update your details and picture.</p>
            <a href="profile.jsp" class="btn btn-outline-primary"><i class="bi bi-pencil"></i> Edit</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-chat-dots icon"></i> Chat Room</h5>
            <p>Message peers and mentors.</p>
            <a href="chat_select.jsp" class="btn btn-outline-primary"><i class="bi bi-chat-left-text"></i> Chat</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-camera-reels icon"></i> Video Lessons</h5>
            <p>Watch and share skill videos.</p>
            <a href="video_lessons.jsp" class="btn btn-outline-primary"><i class="bi bi-play-btn"></i> Learn</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-question-circle icon"></i> Q&A Forum</h5>
            <p>Ask and answer questions.</p>
            <a href="async_questions.jsp" class="btn btn-outline-primary"><i class="bi bi-question-lg"></i> Forum</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-journal-check icon"></i> Quizzes</h5>
            <p>Practice with custom tests.</p>
            <a href="quizzes.jsp" class="btn btn-outline-primary"><i class="bi bi-clipboard-check"></i> Quiz</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-people-fill icon"></i> Group Sessions</h5>
            <p>Collaborate and learn live.</p>
            <a href="group_sessions.jsp" class="btn btn-outline-primary"><i class="bi bi-people"></i> Join</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-tools icon"></i> My Skills</h5>
            <p>List your offered skills.</p>
            <a href="skills.jsp" class="btn btn-outline-primary"><i class="bi bi-person-lines-fill"></i> Skills</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-search icon"></i> Discover Peers</h5>
            <p>Find peers with matching interests.</p>
            <a href="PeerMatchServlet" class="btn btn-outline-primary"><i class="bi bi-search-heart"></i> Find</a>
        </div>
        <div class="feature-card">
            <h5><i class="bi bi-inboxes icon"></i> My Requests</h5>
            <p>Check your sent and received skill requests.</p>
            <a href="ViewRequestServlet" class="btn btn-outline-primary"><i class="bi bi-inbox"></i> View</a>
        </div>
        <div class="feature-card">
    <h5><i class="bi bi-file-earmark-arrow-up icon"></i> Document Sharing</h5>
    <p>Upload and share learning resources.</p>
    <a href="shared_docs.jsp" class="btn btn-outline-primary">
        <i class="bi bi-file-text"></i> Share
    </a>
</div>
        
    </div>
</div>

<!-- Footer -->
<footer>
    <p>© 2025 SkillSwap Platform. All rights reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
