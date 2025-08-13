package com.example.kechengsheji.servlets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/PersonalInfoServlet")
public class PersonalInfoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:mysql://localhost:3306/book_management?useUnicode=true&characterEncoding=UTF-8";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "123456";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            request.setAttribute("errorMessage", "请先登录");
            response.sendRedirect("login.jsp");
            return;
        }

        // 查询用户名和密码
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
            int userId = (Integer) session.getAttribute("userId");
            System.out.println("进入数据库查询用户名，用户ID：" + userId);
            String selectSql = "SELECT username, password FROM user WHERE id =?";

            try (PreparedStatement pstmt = conn.prepareStatement(selectSql)) {
                pstmt.setInt(1, userId);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        String username = rs.getString("username");
                        String password = rs.getString("password");
                        request.setAttribute("userName", username);
                        // 通过循环实现字符串重复，替代repeat方法
                        StringBuilder mask = new StringBuilder();
                        for (int i = 0; i < password.length(); i++) {
                            mask.append('•');
                        }
                        request.setAttribute("userPassword", mask.toString());
                        session.setAttribute("username", username); // 缓存用户名到session
                    } else {
                        request.setAttribute("errorMessage", "用户信息不存在");
                        session.invalidate();
                        response.sendRedirect("login.jsp");
                        return;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "数据库查询失败: " + e.getMessage());
        }

        request.getRequestDispatcher("personal_info.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("changePassword".equals(action)) {
            handlePasswordChange(request, response);
        } else {
            doGet(request, response);
        }
    }

    private void handlePasswordChange(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // 保持原有代码不变
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.getWriter().write("error:session_expired");
            return;
        }

        int userId;
        String newPassword;

        try {
            userId = Integer.parseInt(session.getAttribute("userId").toString());
            newPassword = request.getParameter("newPassword");
        } catch (Exception e) {
            response.getWriter().write("error:invalid_params");
            return;
        }

        if (newPassword == null || newPassword.length() < 6) {
            response.getWriter().write("error:password_too_short");
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
            String updateSql = "UPDATE user SET password =? WHERE id =?";
            try (PreparedStatement pstmt = conn.prepareStatement(updateSql)) {
                pstmt.setString(1, newPassword);
                pstmt.setInt(2, userId);
                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    response.getWriter().write("success");
                } else {
                    response.getWriter().write("error:update_failed");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("error:database_error");
        }
    }
}