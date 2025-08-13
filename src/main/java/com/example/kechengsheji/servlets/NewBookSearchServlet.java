package com.example.kechengsheji.servlets;

import com.example.kechengsheji.views.Book;
import com.example.kechengsheji.views.NewBook;
import com.example.kechengsheji.util.DbUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet("/searchNewBooks")
public class NewBookSearchServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String title = request.getParameter("title");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        // 构建SQL查询
        StringBuilder sql = new StringBuilder("SELECT b.id, b.title, b.author, " +
                "n.publish_date, n.arrival_date, n.publisher, n.is_promoted " +
                "FROM book b JOIN new_book n ON b.id = n.book_id WHERE 1=1");

        List<Object> params = new ArrayList<>();

        // 添加书名条件
        if (title != null && !title.trim().isEmpty()) {
            sql.append(" AND b.title LIKE ?");
            params.add("%" + title.trim() + "%");
        }

        // 添加日期范围条件
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            sql.append(" AND n.publish_date >= ?");
            params.add(LocalDate.parse(startDateStr));
        }
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            sql.append(" AND n.publish_date <= ?");
            params.add(LocalDate.parse(endDateStr));
        }

        sql.append(" ORDER BY n.arrival_date DESC");

        List<NewBook> newBooks = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DbUtil.getCon();
            pstmt = conn.prepareStatement(sql.toString());

            // 设置参数
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof LocalDate) {
                    // 将LocalDate转换为java.sql.Date
                    pstmt.setDate(i + 1, java.sql.Date.valueOf((LocalDate) param));
                } else {
                    pstmt.setObject(i + 1, param);
                }
            }

            rs = pstmt.executeQuery();

            while (rs.next()) {
                NewBook newBook = new NewBook();
                Book book = new Book();

                // 设置图书信息
                book.setId(rs.getLong("id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                newBook.setBook(book);

                // 设置新书信息 - 将java.sql.Date转换为java.time.LocalDate
                java.sql.Date publishDateSql = rs.getDate("publish_date");
                if (publishDateSql != null) {
                    LocalDate publishDate = publishDateSql.toLocalDate();
                    newBook.setPublishDate(publishDate);
                }

                java.sql.Date arrivalDateSql = rs.getDate("arrival_date");
                if (arrivalDateSql != null) {
                    LocalDate arrivalDate = arrivalDateSql.toLocalDate();
                    newBook.setArrivalDate(arrivalDate);
                }

                newBook.setPublisher(rs.getString("publisher"));
                newBook.setIsPromoted(rs.getBoolean("is_promoted"));

                newBooks.add(newBook);
            }
        } catch (ClassNotFoundException | SQLException e) {
            request.setAttribute("error", "数据库操作失败: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        request.setAttribute("newBooks", newBooks);
        request.getRequestDispatcher("/userHome.jsp").forward(request, response);
    }
}