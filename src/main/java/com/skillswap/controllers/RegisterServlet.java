    package com.skillswap.controllers;

    import com.skillswap.models.DBUtil;

    import javax.servlet.*;
    import javax.servlet.http.*;
    import java.io.IOException;
    import java.sql.*;

    public class RegisterServlet extends HttpServlet {
        protected void doPost(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            try (Connection conn = DBUtil.getConnection()) {
                String checkSql = "SELECT * FROM users WHERE email=?";
                PreparedStatement checkStmt = conn.prepareStatement(checkSql);
                checkStmt.setString(1, email);
                ResultSet rs = checkStmt.executeQuery();

                if (rs.next()) {
                    request.setAttribute("error", "Email already exists.");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                    return;
                }

                String insertSql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
                PreparedStatement stmt = conn.prepareStatement(insertSql);
                stmt.setString(1, name);
                stmt.setString(2, email);
                stmt.setString(3, password);
                stmt.executeUpdate();

                response.sendRedirect("login.jsp");
            } catch (SQLException e) {
                throw new ServletException("DB error", e);
        
            }
        }
    }
