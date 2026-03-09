<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skillswap.models.User" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String, String>> peers = new ArrayList<>();
    List<Map<String, String>> sentDocs = new ArrayList<>();
    List<Map<String, String>> receivedDocs = new ArrayList<>();

    try (Connection conn = com.skillswap.models.DBUtil.getConnection()) {

        // Load peers
        PreparedStatement peerStmt = conn.prepareStatement("SELECT id, name FROM users WHERE id != ?");
        peerStmt.setInt(1, user.getId());
        ResultSet peerRs = peerStmt.executeQuery();
        while (peerRs.next()) {
            Map<String, String> peer = new HashMap<>();
            peer.put("id", peerRs.getString("id"));
            peer.put("name", peerRs.getString("name"));
            peers.add(peer);
        }
        peerRs.close(); peerStmt.close();

        // Sent documents
        PreparedStatement ps1 = conn.prepareStatement(
            "SELECT sd.*, u.name AS receiverName FROM shared_documents sd JOIN users u ON sd.receiver_id = u.id WHERE sender_id = ? ORDER BY created_at DESC");
        ps1.setInt(1, user.getId());
        ResultSet rs1 = ps1.executeQuery();
        while (rs1.next()) {
            Map<String, String> doc = new HashMap<>();
            doc.put("title", rs1.getString("title"));
            doc.put("link", rs1.getString("link"));
            doc.put("filePath", rs1.getString("file_path"));
            doc.put("created", rs1.getTimestamp("created_at").toString());
            doc.put("peer", rs1.getString("receiverName"));
            sentDocs.add(doc);
        }
        rs1.close(); ps1.close();

        // Received documents
        PreparedStatement ps2 = conn.prepareStatement(
            "SELECT sd.*, u.name AS senderName FROM shared_documents sd JOIN users u ON sd.sender_id = u.id WHERE receiver_id = ? ORDER BY created_at DESC");
        ps2.setInt(1, user.getId());
        ResultSet rs2 = ps2.executeQuery();
        while (rs2.next()) {
            Map<String, String> doc = new HashMap<>();
            doc.put("title", rs2.getString("title"));
            doc.put("link", rs2.getString("link"));
            doc.put("filePath", rs2.getString("file_path"));
            doc.put("created", rs2.getTimestamp("created_at").toString());
            doc.put("peer", rs2.getString("senderName"));
            receivedDocs.add(doc);
        }
        rs2.close(); ps2.close();

    } catch (Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Share Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body class="bg-light">

<div class="container mt-5">
    <h3 class="text-center text-primary mb-4">📄 Share a Document with Peer</h3>

    <form action="DocumentShareServlet" method="post" enctype="multipart/form-data" class="shadow p-4 bg-white rounded">
        <div class="mb-3">
            <label class="form-label">Peer Name</label>
            <select class="form-select" name="receiverId" required>
                <option value="">Select a peer</option>
                <% for (Map<String, String> peer : peers) { %>
                    <option value="<%= peer.get("id") %>"><%= peer.get("name") %></option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Document Title</label>
            <input type="text" name="title" class="form-control" placeholder="e.g., Java Notes" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Cloud Link (optional)</label>
            <input type="url" name="link" class="form-control" placeholder="https://drive.google.com/..." />
        </div>

        <div class="mb-3">
            <label class="form-label">Upload File (optional)</label>
            <input type="file" name="file" class="form-control" />
        </div>

        <button type="submit" class="btn btn-primary w-100">Share Document</button>
    </form>

    <!-- Buttons to View -->
    <div class="mt-4 d-flex justify-content-between">
        <button class="btn btn-outline-primary w-30" data-bs-toggle="modal" data-bs-target="#sentModal">📤 View Sent</button>
        <button class="btn btn-outline-success w-30" data-bs-toggle="modal" data-bs-target="#receivedModal">📥 View Received</button>
        <a href="dashboard.jsp" class="btn btn-outline-secondary w-30">🏠 Dashboard</a>
    </div>
</div>

<!-- Sent Modal -->
<div class="modal fade" id="sentModal" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-scrollable">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title">📤 Documents You Shared</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <% if (sentDocs.isEmpty()) { %>
            <p class="text-muted">You haven't shared any documents yet.</p>
        <% } else { %>
            <ul class="list-group">
            <% for (Map<String, String> doc : sentDocs) { %>
                <li class="list-group-item">
                    <strong><%= doc.get("title") %></strong> to <em><%= doc.get("peer") %></em><br/>
                    Shared on: <%= doc.get("created") %><br/>
                    <% if (doc.get("link") != null && !doc.get("link").isEmpty()) { %>
                        🔗 <a href="<%= doc.get("link") %>" target="_blank">Drive Link</a><br/>
                    <% } %>
                    <% if (doc.get("filePath") != null && !doc.get("filePath").isEmpty()) { %>
                        📎 <a href="<%= doc.get("filePath") %>" target="_blank">Download File</a>
                    <% } %>
                </li>
            <% } %>
            </ul>
        <% } %>
      </div>
    </div>
  </div>
</div>

<!-- Received Modal -->
<div class="modal fade" id="receivedModal" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-scrollable">
    <div class="modal-content">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">📥 Documents You Received</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <% if (receivedDocs.isEmpty()) { %>
            <p class="text-muted">No documents received yet.</p>
        <% } else { %>
            <ul class="list-group">
            <% for (Map<String, String> doc : receivedDocs) { %>
                <li class="list-group-item">
                    <strong><%= doc.get("title") %></strong> from <em><%= doc.get("peer") %></em><br/>
                    Received on: <%= doc.get("created") %><br/>
                    <% if (doc.get("link") != null && !doc.get("link").isEmpty()) { %>
                        🔗 <a href="<%= doc.get("link") %>" target="_blank">Drive Link</a><br/>
                    <% } %>
                    <% if (doc.get("filePath") != null && !doc.get("filePath").isEmpty()) { %>
                        📎 <a href="<%= doc.get("filePath") %>" target="_blank">Download File</a>
                    <% } %>
                </li>
            <% } %>
            </ul>
        <% } %>
      </div>
    </div>
  </div>
</div>

</body>
</html>
