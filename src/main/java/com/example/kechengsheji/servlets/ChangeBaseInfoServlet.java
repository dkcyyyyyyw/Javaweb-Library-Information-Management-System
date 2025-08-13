package com.example.kechengsheji.servlets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/changeBaseInfoServlet")
public class ChangeBaseInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置请求和响应编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain;charset=UTF-8");

        // 获取参数
        String username = request.getParameter("username");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String major = request.getParameter("major");

        // 数据库连接信息（与JSP保持一致）
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?serverTimezone=UTC";
        String dbUsername = "root";
        String dbPassword = "123456";

        try (Connection conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword)) {
            // 更新基础信息SQL（根据实际表结构调整列名）
            String sql = "UPDATE user SET name = ?, gender = ?, major = ? WHERE username = ?";

            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, name);
                pstmt.setString(2, gender);
                pstmt.setString(3, major);
                pstmt.setString(4, username);

                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    response.getWriter().write("success");
                } else {
                    response.getWriter().write("更新失败：用户不存在");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("数据库错误：" + e.getMessage());
        }
    }
}
