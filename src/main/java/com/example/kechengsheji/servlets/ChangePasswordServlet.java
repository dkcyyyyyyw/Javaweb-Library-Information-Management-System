package com.example.kechengsheji.servlets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;

@WebServlet("/changePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 接收参数
        String username = request.getParameter("username");
        String newPassword = request.getParameter("newPassword");

        // 数据库连接信息（需与 JSP 保持一致）
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?serverTimezone=UTC";
        String dbUsername = "root";
        String dbPassword = "123456";

        try (Connection conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);
             PreparedStatement pstmt = conn.prepareStatement("UPDATE user SET password = ? WHERE username = ?")) {

            pstmt.setString(1, newPassword);
            pstmt.setString(2, username);

            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                response.getWriter().write("success"); // 返回成功标识
            } else {
                response.getWriter().write("修改失败：用户不存在");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("数据库错误：" + e.getMessage());
        }
    }
}