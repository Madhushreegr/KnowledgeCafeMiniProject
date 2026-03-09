package com.skillswap.controllers;

import com.skillswap.models.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/chat")
public class ChatServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String toId = request.getParameter("to");
        if (toId == null) {
            response.sendRedirect("chat_select.jsp");
            return;
        }

        request.setAttribute("toId", Integer.parseInt(toId));
        request.getRequestDispatcher("chat.jsp").forward(request, response);
    }
}
