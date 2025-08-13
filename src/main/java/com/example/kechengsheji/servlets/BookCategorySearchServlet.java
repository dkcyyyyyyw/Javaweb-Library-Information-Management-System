package com.example.kechengsheji.servlets;

import com.example.kechengsheji.views.BookCategory;
import com.example.kechengsheji.util.DbUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/searchCategory")
public class BookCategorySearchServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取请求参数并去除前后空格
        String categoryName = request.getParameter("categoryName") != null ?
                request.getParameter("categoryName").trim() : null;
        String description = request.getParameter("description") != null ?
                request.getParameter("description").trim() : null;

        // 构建SQL查询语句
        StringBuilder sql = new StringBuilder("SELECT id, category_name, description FROM book_category WHERE 1=1");
        List<Object> params = new ArrayList<>();

        // 添加分类名称条件
        if (categoryName != null && !categoryName.isEmpty()) {
            sql.append(" AND category_name LIKE ?");
            params.add("%" + categoryName + "%");
        }

        // 添加描述条件
        if (description != null && !description.isEmpty()) {
            sql.append(" AND description LIKE ?");
            params.add("%" + description + "%");
        }

        // 添加排序条件
        sql.append(" ORDER BY id ASC");

        List<BookCategory> categories = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // 1. 获取数据库连接
            conn = DbUtil.getCon();

            // 2. 创建PreparedStatement
            pstmt = conn.prepareStatement(sql.toString());

            // 3. 设置参数
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }

            // 4. 执行查询
            rs = pstmt.executeQuery();

            // 5. 处理结果集
            while (rs.next()) {
                BookCategory category = new BookCategory();
                category.setId(rs.getLong("id"));
                category.setCategoryName(rs.getString("category_name"));
                category.setDescription(rs.getString("description"));
                categories.add(category);
            }

        } catch (ClassNotFoundException e) {
            request.setAttribute("error", "数据库驱动加载失败: " + e.getMessage());
            e.printStackTrace();
        } catch (SQLException e) {
            request.setAttribute("error", "数据库操作失败: " + e.getMessage());
            e.printStackTrace();
        } finally {
            // 6. 关闭资源
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        // 设置请求属性
        request.setAttribute("categories", categories);
        request.setAttribute("categoryName", categoryName);
        request.setAttribute("description", description);

        // 转发到JSP
        request.getRequestDispatcher("/userHome.jsp").forward(request, response);
    }
}