<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.sql.*" %>
<%@ page import="com.skillswap.models.User, com.skillswap.models.DBUtil" %>
<%@ page session="true" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<User> peers = new ArrayList<>();
    try (Connection conn = DBUtil.getConnection()) {
        PreparedStatement ps = conn.prepareStatement(
            "SELECT id, name, email, profile_pic FROM users WHERE id != ? AND role = 'user'"
        );
        ps.setInt(1, user.getId());
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            User peer = new User();
            peer.setId(rs.getInt("id"));
            peer.setName(rs.getString("name"));
            peer.setEmail(rs.getString("email"));
            peer.setProfilePic(rs.getString("profile_pic"));
            peers.add(peer);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Select Peer to Chat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-image: url('https://img.pikbest.com/wp/202346/interface-application-light-blue-background-showcases-3d-rendering-of-chat_9735370.jpg!sw800');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
            background-position: center;
        }
        .overlay {
            background-color: rgba(255, 255, 255, 0.85);
            min-height: 100vh;
            padding: 40px;
        }
        .peer-card {
            background: #fff;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 15px;
            box-shadow: 0 0 12px rgba(0, 0, 0, 0.08);
            transition: all 0.2s ease-in-out;
        }
        .peer-card:hover {
            background: #eaf7ff;
            transform: translateY(-3px);
        }
        .avatar {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 50%;
            border: 2px solid #ddd;
        }
    </style>
</head>
<body>
<div class="overlay">
    <div class="container">
        <h3 class="mb-4">💬 Select a Peer to Chat With</h3>

        <% if (peers.isEmpty()) { %>
            <div class="alert alert-info">No peers found.</div>
        <% } else {
            for (User peer : peers) {
                String avatar = (peer.getProfilePic() != null && !peer.getProfilePic().isEmpty())
                                ? peer.getProfilePic()
                                : "images/avathar.png"; // fallback image
        %>
            <div class="peer-card d-flex align-items-center">
                <img class="avatar me-3" src="<%= avatar %>" alt="Avatar">
                <div>
                    <h5 class="mb-0"><%= peer.getName() %></h5>
                    <small><%= peer.getEmail() %></small><br>
                    <a href="chat?to=<%= peer.getId() %>" class="btn btn-sm btn-outline-primary mt-2">Start Chat</a>
                </div>
            </div>
        <%  } } %>

        <a href="dashboard.jsp" class="btn btn-secondary mt-4">← Back to Dashboard</a>
    </div>
</div>
</body>
</html>
