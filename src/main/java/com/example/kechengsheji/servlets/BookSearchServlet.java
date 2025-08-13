package com.example.kechengsheji.servlets;

import com.example.kechengsheji.util.DbUtil;
import com.example.kechengsheji.views.Book;
import com.example.kechengsheji.views.BookCategory;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/searchBooks")
public class BookSearchServlet extends HttpServlet {
    private DbUtil dbUtil;

    @Override
    public void init() throws ServletException {
        WebApplicationContext ctx = WebApplicationContextUtils.getWebApplicationContext(getServletContext());
        dbUtil = ctx.getBean(DbUtil.class);
    }
/*
    1、WebApplicationContextUtils.getWebApplicationContext(getServletContext())：
    获取 Spring 的 WebApplicationContext 实例。
    2、ctx.getBean(DbUtil.class)：从 Spring 容器中获取 DbUtil 类型的 Bean。
*/

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        String title = request.getParameter("title");
        String author = request.getParameter("author");

        String sql = "SELECT b.id, b.title, b.author, b.isbn, b.price, bc.category_name " +
                "FROM book b " +
                "JOIN book_category bc ON b.category_id = bc.id " +
                getWhereClause(title, author);
        List<Object> params = getQueryParams(title, author);

        List<Book> books = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = dbUtil.getCon();
            if (conn == null) {
                throw new SQLException("数据库连接为空");
            }
            pstmt = conn.prepareStatement(sql);
            setQueryParameters(pstmt, params);
            rs = pstmt.executeQuery();
            books = mapResultSetToBooks(rs);
        } catch (ClassNotFoundException e) {
            request.setAttribute("error", "数据库驱动未找到：" + e.getMessage());
        } catch (SQLException e) {
            request.setAttribute("error", "数据库查询失败：" + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(conn, pstmt, rs);
        }

        handleResult(request, books);
        request.getRequestDispatcher("userHome.jsp").forward(request, response);
    }


    private String getWhereClause(String title, String author) {
        StringBuilder whereClause = new StringBuilder(" WHERE 1 = 1");
        if (isNotEmpty(title)) {
            whereClause.append(" AND b.title LIKE ?");
        }
        if (isNotEmpty(author)) {
            whereClause.append(" AND b.author LIKE ?");
        }
        return whereClause.toString();
    }

    private List<Object> getQueryParams(String title, String author) {
        List<Object> params = new ArrayList<>();
        if (isNotEmpty(title)) {
            params.add("%" + title.trim() + "%");
        }
        if (isNotEmpty(author)) {
            params.add("%" + author.trim() + "%");
        }
        return params;
    }

    private void setQueryParameters(PreparedStatement pstmt, List<Object> params) throws SQLException {
        for (int i = 0; i < params.size(); i++) {
            pstmt.setObject(i + 1, params.get(i));
        }
    }

    private List<Book> mapResultSetToBooks(ResultSet rs) throws SQLException {
        List<Book> books = new ArrayList<>();
        while (rs.next()) {
            Book book = new Book();
            book.setId(rs.getLong("id"));
            book.setTitle(rs.getString("title"));
            book.setAuthor(rs.getString("author"));
            book.setIsbn(rs.getString("isbn"));
            book.setPrice(rs.getDouble("price"));

            BookCategory category = new BookCategory();
            category.setCategoryName(rs.getString("category_name"));
            book.setCategory(category);
            books.add(book);
        }
        return books;
    }

    private void closeResources(Connection conn, Statement stmt, ResultSet rs) {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) dbUtil.close(conn);
        } catch (SQLException e) {
            System.err.println("资源关闭失败：" + e.getMessage());
        }
    }

    private void handleResult(HttpServletRequest request, List<Book> books) {
        if (books.isEmpty()) {
            request.setAttribute("error", "未找到符合条件的图书记录");
        } else {
            request.setAttribute("books", books);
        }
    }

    private boolean isNotEmpty(String value) {
        return value != null && !value.trim().isEmpty();
    }
}