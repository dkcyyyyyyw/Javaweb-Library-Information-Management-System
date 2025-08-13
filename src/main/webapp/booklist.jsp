<%@ page import="java.util.Map" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>图书基础信息</title>
    <style>
        table {
            margin: 0 auto;
            width: 95%;
            max-width: 1200px;
            border-collapse: collapse;
            border: 2px solid #333;
        }
        th, td {
            padding: 15px;
            border: 1px solid #bbb;
            font-size: 1.1em;
        }
        th {
            background-color: #f0f0f0;
            font-weight: bold;
        }
        a {
            text-decoration: none;
            color: #0066cc;
        }
        a:hover {
            text-decoration: underline;
        }
        /* 新增样式，设置操作列宽度 */
        table td:last-child {
            width: 120px; /* 调整此宽度值可改变操作列宽度 */
        }
    </style>
</head>
<body>
<h1>图书基础信息</h1>
<a href="bookadd.jsp">新增图书</a>

<%-- 数据库连接与数据查询（保持不变） --%>
<%
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
    String username = "root";
    String password = "123456";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);
        stmt = conn.createStatement();

        String sql = "SELECT " +
                "b.id, b.title, b.author, b.isbn, b.price, c.category_name " +
                "FROM book b " +
                "LEFT JOIN book_category c ON b.category_id = c.id";

        rs = stmt.executeQuery(sql);

        List<Map<String, Object>> books = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> book = new HashMap<>();
            book.put("id", rs.getInt("id"));
            book.put("title", rs.getString("title"));
            book.put("author", rs.getString("author"));
            book.put("isbn", rs.getString("isbn"));
            book.put("price", rs.getDouble("price"));
            book.put("categoryName", rs.getString("category_name"));
            books.add(book);
        }

        request.setAttribute("books", books);

    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<table>
    <tr>
        <th>ID</th>
        <th>书名</th>
        <th>作者</th>
        <th>ISBN</th>
        <th>价格</th>
        <th>分类</th>
        <th>操作</th>
    </tr>
    <c:forEach items="${books}" var="book">
        <tr>
            <td>${book.id}</td>
            <td>${book.title}</td>
            <td>${book.author}</td>
            <td>${book.isbn}</td>
            <td>${book.price}</td>
            <td>${book.categoryName}</td>
            <td>
                <a href="bookedit.jsp?id=${book.id}">编辑</a>
                <a href="bookdelete.jsp?id=${book.id}">删除</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>