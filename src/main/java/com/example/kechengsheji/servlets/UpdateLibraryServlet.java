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

@WebServlet("/update.do") // 与表单action路径一致
public class UpdateLibraryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 设置请求编码
        request.setCharacterEncoding("UTF-8");
        // 获取表单参数
        String id = request.getParameter("id");
        String libraryName = request.getParameter("libraryName");
        String location = request.getParameter("location");
        String errorMessage = "";

        // 校验参数（必填项检查）
        if (id == null || id.isEmpty() || libraryName == null || libraryName.isEmpty() || location == null || location.isEmpty()) {
            errorMessage = "错误：所有字段均为必填项";
            request.setAttribute("errorMessage", errorMessage);
            // 回退到编辑页面
            request.getRequestDispatcher("/libraryedit").forward(request, response);
            return;
        }

        // 数据库更新操作
        try {
            // 数据库连接配置（与编辑页面一致）
            String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8";
            String username = "root";
            String password = "123456";

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(jdbcUrl, username, password);
                 PreparedStatement pstmt = conn.prepareStatement("UPDATE library SET library_name = ?, location = ? WHERE id = ?")) {

                pstmt.setString(1, libraryName);
                pstmt.setString(2, location);
                pstmt.setInt(3, Integer.parseInt(id));

                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    // 重定向到列表页（更新成功）
                    response.sendRedirect(request.getContextPath() + "/adminHome.jsp");
                    return;
                } else {
                    errorMessage = "错误：未找到要更新的书库记录";
                }
            }
        } catch (NumberFormatException e) {
            errorMessage = "错误：书库ID必须为有效数字";
        } catch (SQLException e) {
            errorMessage = "数据库错误：" + e.getMessage();
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            errorMessage = "错误：数据库驱动未找到";
            e.printStackTrace();
        } catch (Exception e) {
            errorMessage = "系统错误：" + e.getMessage();
            e.printStackTrace();
        }

        // 携带错误信息回退到编辑页面
        request.setAttribute("errorMessage", errorMessage);
        request.setAttribute("id", id); // 保留原有ID，用于重新填充表单
        request.setAttribute("libraryName", libraryName); // 保留用户输入的内容
        request.setAttribute("location", location);
        request.getRequestDispatcher("/libraryedit.jsp").forward(request, response);
    }
}
