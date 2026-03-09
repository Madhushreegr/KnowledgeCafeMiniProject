package com.skillswap.controllers;

import com.skillswap.models.DBUtil;
import com.skillswap.models.Message;
import com.skillswap.models.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/pollMessages")
public class ChatPollServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) return;

        int senderId = user.getId();
        int receiverId = Integer.parseInt(request.getParameter("receiverId"));

        List<Message> messages = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM messages WHERE " +
                         "(sender_id = ? AND receiver_id = ?) OR " +
                         "(sender_id = ? AND receiver_id = ?) ORDER BY timestamp ASC";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);
            ps.setInt(3, receiverId);
            ps.setInt(4, senderId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Message msg = new Message();
                msg.setSenderId(rs.getInt("sender_id"));
                msg.setReceiverId(rs.getInt("receiver_id"));
                msg.setContent(rs.getString("content"));
                msg.setTimestamp(rs.getTimestamp("timestamp"));
                messages.add(msg);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("messages", messages);
        request.setAttribute("selfId", senderId);
        request.getRequestDispatcher("chat_messages.jsp").forward(request, response);
    }
}
