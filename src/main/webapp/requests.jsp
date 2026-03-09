<%@ page import="java.util.*" %>
<%@ include file="header.jsp" %>

<div class="container mt-5 mb-5">
    <h3 class="text-center text-primary mb-4">Skill Requests</h3>

    <!-- Sent Requests -->
    <div class="mb-5">
        <h5 class="text-secondary">Requests You've Sent</h5>
        <table class="table table-bordered">
            <thead class="table-light">
                <tr><th>To</th><th>Skill</th><th>Status</th><th>Date</th></tr>
            </thead>
            <tbody>
            <%
                List<Map<String, String>> sent = (List<Map<String, String>>) request.getAttribute("sent");
                if (sent == null || sent.isEmpty()) {
            %>
                <tr><td colspan="4" class="text-center text-muted">No requests sent yet.</td></tr>
            <% } else {
                for (Map<String, String> req : sent) { %>
                <tr>
                    <td><%= req.get("to") %></td>
                    <td><%= req.get("skill") %></td>
                    <td><%= req.get("status") %></td>
                    <td><%= req.get("date") %></td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>

    <!-- Received Requests -->
    <div>
        <h5 class="text-secondary">Requests You've Received</h5>
        <table class="table table-bordered">
            <thead class="table-light">
                <tr><th>From</th><th>Skill</th><th>Status</th><th>Date</th><th>Action</th></tr>
            </thead>
            <tbody>
            <%
                List<Map<String, String>> received = (List<Map<String, String>>) request.getAttribute("received");
                if (received == null || received.isEmpty()) {
            %>
                <tr><td colspan="5" class="text-center text-muted">No incoming requests.</td></tr>
            <% } else {
                for (Map<String, String> req : received) { %>
                <tr>
                    <td><%= req.get("from") %></td>
                    <td><%= req.get("skill") %></td>
                    <td><%= req.get("status") %></td>
                    <td><%= req.get("date") %></td>
                    <td>
                        <% if ("pending".equals(req.get("status"))) { %>
                        <form action="RequestStatusServlet" method="post" class="d-flex">
                            <input type="hidden" name="requestId" value="<%= req.get("id") %>">
                            <button name="action" value="accept" class="btn btn-success btn-sm me-2">Accept</button>
                            <button name="action" value="reject" class="btn btn-danger btn-sm">Reject</button>
                        </form>
                        <% } else { %>
                        <span class="text-muted">No Action</span>
                        <% } %>
                    </td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="footer.jsp" %>
