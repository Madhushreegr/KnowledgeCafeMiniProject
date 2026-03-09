<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.skillswap.models.VideoLesson" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String type = request.getParameter("type");
    String activeType = (type == null || type.equals("all")) ? "all" : type;
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Video Lessons</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container py-4">

    <!-- Title + Back to Dashboard Button -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Video Lessons</h2>
        <a href="dashboard.jsp" class="btn btn-secondary">← Back to Dashboard</a>
    </div>

    <% if ("deleted".equals(success)) { %>
        <div class="alert alert-success">Video deleted successfully.</div>
    <% } %>

    <!-- Filter Buttons -->
    <div class="mb-3">
        <a href="videoLessons?type=my" class="btn <%= "my".equals(activeType) ? "btn-primary" : "btn-outline-primary" %>">My Videos</a>
        <a href="videoLessons?type=peer" class="btn <%= "peer".equals(activeType) ? "btn-primary" : "btn-outline-primary" %>">Peer Videos</a>
    </div>

    <!-- Upload Form -->
    <form action="uploadVideo" method="post" enctype="multipart/form-data" class="row g-2 mb-4">
        <div class="col-md-4">
            <input type="text" name="title" placeholder="Video Title" class="form-control" required>
        </div>
        <div class="col-md-5">
            <input type="file" name="videoFile" class="form-control" accept="video/*" required>
        </div>
        <div class="col-md-3">
            <button type="submit" class="btn btn-success w-100">Upload Video</button>
        </div>
    </form>

    <!-- Video List -->
    <div class="row">
        <%
            List<VideoLesson> videos = (List<VideoLesson>) request.getAttribute("videos");
            if (videos != null && !videos.isEmpty()) {
                for (VideoLesson v : videos) {
        %>
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <video width="100%" height="200" controls>
                    <source src="videoStream?file=<%= v.getFilename() %>" type="video/mp4">
                    Your browser doesn't support video.
                </video>
                <div class="card-body">
                    <h5><%= v.getTitle() %></h5>
                    <p class="text-muted">Uploaded on <%= v.getUploadDate() %></p>
                    <% if (userId != null && userId.equals(v.getUserId())) { %>
                        <form method="post" action="deleteVideo" onsubmit="return confirm('Delete this video?');">
                            <input type="hidden" name="id" value="<%= v.getId() %>">
                            <input type="hidden" name="filename" value="<%= v.getFilename() %>">
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
                    <% } %>
                </div>
            </div>
        </div>
        <%
                }
            } else {
        %>
        <div class="col-12 text-center text-muted">No videos found.</div>
        <% } %>
    </div>
</div>

<!-- Floating Home Button -->
<a href="dashboard.jsp" class="btn btn-primary rounded-circle"
   style="position: fixed; bottom: 20px; right: 20px; width: 50px; height: 50px; text-align: center; padding: 12px;">
    🏠
</a>

</body>
</html>
