<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8"%>
<%@ page import="com.skillswap.models.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int selfId = user.getId();
    int toId = (request.getAttribute("toId") != null)
               ? (Integer) request.getAttribute("toId")
               : Integer.parseInt(request.getParameter("to"));

    String peerName = "Unknown";
    try {
        java.sql.Connection conn = com.skillswap.models.DBUtil.getConnection();
        java.sql.PreparedStatement ps = conn.prepareStatement("SELECT name FROM users WHERE id = ?");
        ps.setInt(1, toId);
        java.sql.ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            peerName = rs.getString("name");
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chat</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="js/chat.js"></script>
    <style>
        body {
            background-image: url('https://png.pngtree.com/background/20230619/original/pngtree-light-blue-background-with-3d-rendered-chat-application-interface-picture-image_3761201.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
            background-position: center;
        }
        .chat-container {
            width: 100%;
            max-width: 600px;
            margin: 50px auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 0 25px rgba(0, 0, 0, 0.1);
        }
        .chat-box {
            height: 400px;
            overflow-y: auto;
            padding: 10px;
            background-color: #f1f5fa;
            border: 1px solid #dee2e6;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .msg-self {
            text-align: right;
            color: #0d6efd;
        }
        .msg-peer {
            text-align: left;
            color: #111;
        }
        .form-control {
            border-radius: 25px;
        }
        .btn-send {
            border-radius: 25px;
        }
        .btn-back {
            margin-top: 20px;
            border-radius: 20px;
            font-weight: 500;
        }

        @media (max-width: 576px) {
            .chat-container {
                margin: 20px;
                padding: 20px;
            }
            .chat-box {
                height: 300px;
            }
        }
    </style>
</head>
<body>

<div class="chat-container shadow-lg">
    <h4 class="mb-4 text-center">💬 Chat with <%= peerName %></h4>

    <div id="chat-box" class="chat-box"></div>

    <form id="chat-form" class="input-group">
        <input type="hidden" id="selfId" value="<%= selfId %>">
        <input type="hidden" id="receiverId" value="<%= toId %>">
        <input type="text" id="message" class="form-control me-2" placeholder="Type your message..." required>
        <button type="submit" class="btn btn-primary btn-send">Send</button>
    </form>

    <div class="text-center">
        <a href="chat_select.jsp" class="btn btn-outline-secondary btn-back">← Back to Peers</a>
    </div>
</div>

<script>
    window.onload = function () {
        startPolling();
    };
</script>
</body>
</html>
