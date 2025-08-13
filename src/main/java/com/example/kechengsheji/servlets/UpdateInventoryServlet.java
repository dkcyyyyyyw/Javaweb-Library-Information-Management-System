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

@WebServlet("/updatebookInventory.do") // 与表单action路径一致
public class UpdateInventoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 设置请求编码
        request.setCharacterEncoding("UTF-8");

        // 获取表单参数
        String id = request.getParameter("id");
        String bookId = request.getParameter("book.id");
        String libraryId = request.getParameter("library.id");
        String stockQuantityStr = request.getParameter("stockQuantity");
        String availableQuantityStr = request.getParameter("availableQuantity");
        String shelfLocation = request.getParameter("shelfLocation");
        String errorMessage = "";

        // 校验必填参数
        if (id == null || id.isEmpty() || bookId == null || libraryId == null ||
                stockQuantityStr == null || availableQuantityStr == null || shelfLocation == null) {
            errorMessage = "错误：所有字段均为必填项";
            request.setAttribute("errorMessage", errorMessage);
            // 回退到编辑页面
            request.getRequestDispatcher("/bookInventoryedit.jsp").forward(request, response);
            return;
        }

        // 校验数字参数格式
        int stockQuantity, availableQuantity;
        try {
            stockQuantity = Integer.parseInt(stockQuantityStr);
            availableQuantity = Integer.parseInt(availableQuantityStr);
            if (stockQuantity < 0 || availableQuantity < 0) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            errorMessage = "错误：库存数量和可用数量必须为非负整数";
            request.setAttribute("errorMessage", errorMessage);
            request.getRequestDispatcher("/bookInventoryedit.jsp").forward(request, response);
            return;
        }

        // 数据库更新操作
        try {
            // 数据库连接配置（请替换为实际参数）
            String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8";
            String username = "root";
            String password = "123456";

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(jdbcUrl, username, password);
                 PreparedStatement pstmt = conn.prepareStatement(
                         "UPDATE book_inventory " +
                                 "SET book_id = ?, library_id = ?, stock_quantity = ?, available_quantity = ?, shelf_location = ? " +
                                 "WHERE id = ?")) {

                pstmt.setInt(1, Integer.parseInt(bookId));
                pstmt.setInt(2, Integer.parseInt(libraryId));
                pstmt.setInt(3, stockQuantity);
                pstmt.setInt(4, availableQuantity);
                pstmt.setString(5, shelfLocation);
                pstmt.setInt(6, Integer.parseInt(id));

                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    // 更新成功，重定向到列表页
                    response.sendRedirect(request.getContextPath() + "/adminHome.jsp");
                    return;
                } else {
                    errorMessage = "错误：未找到要更新的库存记录";
                }
            }
        } catch (NumberFormatException e) {
            errorMessage = "错误：图书ID或书库ID必须为有效数字";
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

        // 携带错误信息回退到编辑页面，并保留用户输入
        request.setAttribute("errorMessage", errorMessage);
        request.setAttribute("id", id);
        request.setAttribute("book.id", bookId);
        request.setAttribute("library.id", libraryId);
        request.setAttribute("stockQuantity", stockQuantityStr);
        request.setAttribute("availableQuantity", availableQuantityStr);
        request.setAttribute("shelfLocation", shelfLocation);
        request.getRequestDispatcher("/bookInventoryedit.jsp").forward(request, response);
    }
}
