<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skillswap.models.User" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String, String>> sessions = new ArrayList<>();
    try (Connection conn = com.skillswap.models.DBUtil.getConnection()) {
        PreparedStatement ps = conn.prepareStatement("SELECT gs.*, u.name AS host_name FROM group_sessions gs JOIN users u ON gs.host_id = u.id ORDER BY session_date ASC");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Map<String, String> sessionMap = new HashMap<>();
            sessionMap.put("id", rs.getString("id"));
            sessionMap.put("title", rs.getString("title"));
            sessionMap.put("description", rs.getString("description"));
            sessionMap.put("date", rs.getString("session_date"));
            sessionMap.put("host", rs.getString("host_name"));
            sessionMap.put("meetLink", rs.getString("meet_link"));
            sessions.add(sessionMap);
        }
        rs.close(); ps.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Group Sessions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body class="bg-light">
<div class="container mt-5">

    <h2 class="text-center text-primary mb-4">👥 Group Sessions</h2>

    <div class="text-end mb-3">
        <a href="dashboard.jsp" class="btn btn-outline-secondary">🏠 Back to Dashboard</a>
    </div>

    <!-- Create Session -->
    <form action="GroupSessionServlet" method="post" class="bg-white shadow p-4 rounded mb-4">
        <h5>Create a New Session</h5>
        <div class="mb-3">
            <label>Title</label>
            <input type="text" name="title" class="form-control" required />
        </div>
        <div class="mb-3">
            <label>Description</label>
            <textarea name="description" class="form-control" rows="3" required></textarea>
        </div>
        <div class="mb-3">
            <label>Session Date</label>
            <input type="date" name="session_date" class="form-control" required />
        </div>
        <div class="mb-3">
            <label>Meet/Zoom Link (optional)</label>
            <input type="url" name="meet_link" class="form-control" />
        </div>
        <button class="btn btn-success w-100">Create Session</button>
    </form>

    <!-- Upcoming Sessions -->
    <div class="bg-white shadow p-4 rounded">
        <h5 class="mb-3">📅 Available Sessions</h5>
        <% if (sessions.isEmpty()) { %>
            <p class="text-muted">No sessions scheduled.</p>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                    <tr>
                        <th>Title</th>
                        <th>Host</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (Map<String, String> s : sessions) { %>
                        <tr>
                            <td><%= s.get("title") %></td>
                            <td><%= s.get("host") %></td>
                            <td><%= s.get("date") %></td>
                            <td>
                                <!-- Join Session -->
                                <form action="JoinSessionServlet" method="post" class="d-inline">
                                    <input type="hidden" name="session_id" value="<%= s.get("id") %>" />
                                    <button class="btn btn-primary btn-sm">Join</button>
                                </form>

                                <!-- View Participants -->
                                <button class="btn btn-info btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#participantsModal"
                                        onclick="loadParticipants(<%= s.get("id") %>)">👥</button>

                                <!-- Meet Link -->
                                <% if (s.get("meetLink") != null && !s.get("meetLink").isEmpty()) { %>
                                    <a class="btn btn-success btn-sm" href="<%= s.get("meetLink") %>" target="_blank">🔗</a>
                                <% } %>

                                <!-- Rate -->
                                <button class="btn btn-warning btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#rateModal"
                                        onclick="document.getElementById('rateSessionId').value='<%= s.get("id") %>'">⭐</button>

                                <!-- View Ratings -->
                                <button class="btn btn-secondary btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#ratingsModal"
                                        onclick="loadRatings(<%= s.get("id") %>)">📝</button>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>
</div>

<!-- Participants Modal -->
<div class="modal fade" id="participantsModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header bg-info text-white">
                <h5 class="modal-title">Participants</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="participantsList">Loading...</div>
        </div>
    </div>
</div>

<!-- Rate Session Modal -->
<div class="modal fade" id="rateModal" tabindex="-1">
    <div class="modal-dialog">
        <form class="modal-content" method="post" action="RateSessionServlet">
            <div class="modal-header bg-warning">
                <h5 class="modal-title">Rate This Session</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <input type="hidden" name="session_id" id="rateSessionId" />
                <label>Rating (1-5):</label>
                <input type="number" name="rating" class="form-control" min="1" max="5" required />
                <label class="mt-2">Comment:</label>
                <textarea name="comment" class="form-control" rows="3"></textarea>
            </div>
            <div class="modal-footer">
                <button class="btn btn-primary">Submit</button>
            </div>
        </form>
    </div>
</div>

<!-- View Ratings Modal -->
<div class="modal fade" id="ratingsModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header bg-secondary text-white">
                <h5 class="modal-title">Ratings & Feedback</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="ratingsList">Loading...</div>
        </div>
    </div>
</div>

<!-- JavaScript -->
<script>
    function loadParticipants(sessionId) {
        fetch('ViewParticipantsServlet?session_id=' + sessionId)
            .then(response => response.text())
            .then(data => document.getElementById('participantsList').innerHTML = data)
            .catch(() => document.getElementById('participantsList').innerText = 'Error loading participants.');
    }

    function loadRatings(sessionId) {
        fetch('ViewRatingsServlet?session_id=' + sessionId)
            .then(response => response.text())
            .then(data => document.getElementById('ratingsList').innerHTML = data)
            .catch(() => document.getElementById('ratingsList').innerText = 'Error loading ratings.');
    }
</script>

</body>
</html>
