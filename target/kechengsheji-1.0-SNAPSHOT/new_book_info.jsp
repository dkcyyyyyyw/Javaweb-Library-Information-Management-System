<%@ page import="java.util.Map" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>新书信息</title>
</head>
<body>
<h1>新书信息</h1>
<a href="newBookadd.jsp">新增新书</a>

<%-- 数据库连接与数据查询 --%>
<%
    // 数据库连接参数（已移除不兼容的characterEncoding参数）
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
    String dbUsername = "root";
    String dbPassword = "123456";

    // 初始化JDBC对象
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        // 注册驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        // 获取数据库连接
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);

        // 数据库查询语句（选择nb.publisher字段并使用AS publisher重命名）
        String sql =  "SELECT " +
                "nb.id, " +
                "b.title AS book_title, " +
                "b.author AS book_author, " +
                "nb.publish_date, " +
                "nb.arrival_date, " +
                "nb.publisher AS publisher, " + // 选择publisher字段并重命名为publisher
                "nb.is_promoted " +
                "FROM new_book nb " +
                "JOIN book b ON nb.book_id = b.id";

        // 创建预编译语句（防止SQL注入）
        pstmt = conn.prepareStatement(sql);
        // 执行查询
        rs = pstmt.executeQuery();

        // 将结果转换为JSTL可用的List（模拟JavaBean结构）
        List<Map<String, Object>> newBooks = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> newBook = new HashMap<>();
            // 主表字段
            newBook.put("id", rs.getInt("id"));
            newBook.put("publishDate", rs.getDate("publish_date"));
            newBook.put("arrivalDate", rs.getDate("arrival_date"));
            newBook.put("isPromoted", rs.getBoolean("is_promoted"));
            // 关联表字段（模拟book对象）
            Map<String, Object> book = new HashMap<>();
            book.put("id", rs.getInt("id")); // 假设图书ID与新书ID一致（可根据实际调整）
            book.put("title", rs.getString("book_title"));
            book.put("author", rs.getString("book_author"));
            newBook.put("book", book);
            // 出版社字段（修正为使用rs.getString("publisher")）
            newBook.put("publisher", rs.getString("publisher"));
            // 添加到列表
            newBooks.add(newBook);
        }

        // 将数据存入请求作用域
        request.setAttribute("newBooks", newBooks);

    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
        // 可添加错误提示页面跳转
    } finally {
        // 关闭资源（遵循从小到大顺序）
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<table border="1">
    <tr>
        <th>ID</th>
        <th>书名</th>
        <th>作者</th>
        <th>出版日期</th>
        <th>到货日期</th>
        <th>出版社</th>
        <th>促销</th>
        <th>操作</th>
    </tr>
    <c:forEach items="${newBooks}" var="newBook">
        <tr>
            <td>${newBook.book.id}</td>
            <td>${newBook.book.title}</td>
            <td>${newBook.book.author}</td>
            <td><fmt:formatDate value="${newBook.publishDate}" pattern="yyyy-MM-dd"/></td>
            <td><fmt:formatDate value="${newBook.arrivalDate}" pattern="yyyy-MM-dd"/></td>
            <td>${newBook.publisher}</td>
            <td>${newBook.isPromoted ? "是" : "否"}</td>
            <td>
                <a href="newBookedit.jsp?id=${newBook.book.id}">编辑</a>
                <a href="newBookdelete.jsp?id=${newBook.book.id}">删除</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>