package com.example.kechengsheji.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/delete.do") // 与表单action一致
public class DeleteLibraryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        String errorMessage = "";

        if (id == null || id.isEmpty()) {
            errorMessage = "错误：未提供书库ID";
            request.setAttribute("errorMessage", errorMessage);
            request.getRequestDispatcher("/librarydelete.jsp").forward(request, response);
            return;
        }

        try {
            // 数据库连接配置
            String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8";
            String username = "root";
            String password = "123456";

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(jdbcUrl, username, password);
                 PreparedStatement pstmt = conn.prepareStatement("DELETE FROM library WHERE id = ?")) {

                pstmt.setInt(1, Integer.parseInt(id));
                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    // 删除成功，重定向到列表页
                    response.sendRedirect(request.getContextPath() + "/adminHome.jsp");
                    return;
                } else {
                    errorMessage = "错误：未找到要删除的书库记录";
                }
            }
        } catch (NumberFormatException e) {
            errorMessage = "错误：书库ID必须为有效数字";
        } catch (SQLException e) {
            errorMessage = "数据库错误：" + e.getMessage();
            e.printStackTrace();
        } catch (Exception e) {
            errorMessage = "系统错误：" + e.getMessage();
            e.printStackTrace();
        }

        // 携带错误信息回退到删除确认页
        request.setAttribute("errorMessage", errorMessage);
        request.setAttribute("id", id);
        request.getRequestDispatcher("/librarydelete.jsp").forward(request, response);
    }
}
