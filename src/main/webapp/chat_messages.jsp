<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.skillswap.models.Message" %>

<%
    List<Message> messages = (List<Message>) request.getAttribute("messages");
    int selfId = (Integer) request.getAttribute("selfId");
%>

<% if (messages != null && !messages.isEmpty()) {
    for (Message msg : messages) { %>
        <div class="mb-2 <%= (msg.getSenderId() == selfId) ? "text-end" : "text-start" %>">
            <div class="d-inline-block px-3 py-2 rounded-pill 
                <%= (msg.getSenderId() == selfId) ? "bg-primary text-white" : "bg-light text-dark" %>">
                <%= msg.getContent() %>
            </div><br>
            <small class="text-muted"><%= msg.getTimestamp() %></small>
        </div>
<%  } 
} else { %>
    <div class="text-center text-muted">No messages yet. Start the conversation!</div>
<% } %>
