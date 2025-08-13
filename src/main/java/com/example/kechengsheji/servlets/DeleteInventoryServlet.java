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

@WebServlet("/deletebookInventory.do")
public class DeleteInventoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String errorMsg = "";
        int rowsAffected = 0;

        // 获取库存ID
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            errorMsg = "缺少库存ID参数";
        } else {
            int inventoryId;
            try {
                inventoryId = Integer.parseInt(idParam);

                // 数据库连接
                String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8";
                String username = "root";
                String password = "123456";

                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection conn = DriverManager.getConnection(jdbcUrl, username, password);
                     PreparedStatement pstmt = conn.prepareStatement("DELETE FROM book_inventory WHERE id = ?")) {

                    pstmt.setInt(1, inventoryId);
                    rowsAffected = pstmt.executeUpdate();

                    if (rowsAffected == 0) {
                        errorMsg = "删除失败：未找到对应的库存记录";
                    }
                }
            } catch (NumberFormatException e) {
                errorMsg = "库存ID格式错误";
            } catch (ClassNotFoundException | SQLException e) {
                errorMsg = "数据库操作失败：" + e.getMessage();
                e.printStackTrace();
            }
        }

        // 处理结果
        if (errorMsg.isEmpty()) {
            // 删除成功，重定向到库存列表
            response.sendRedirect(request.getContextPath() + "/adminHome.jsp");
        } else {
            // 失败则返回错误信息（可根据需求调整，此处直接重定向并携带参数）
            response.sendRedirect(request.getContextPath() + "/adminHome.jsp?errorMsg=" + errorMsg);
        }
    }
}