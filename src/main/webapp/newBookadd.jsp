<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>新增新书</title>
</head>
<body>
<h1>新增新书</h1>

<%
    // 数据库连接参数
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
    String username = "root";
    String password = "123456";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    List<Map<String, Object>> bookList = new ArrayList<>();

    try {
        // 注册驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        // 建立连接
        conn = DriverManager.getConnection(jdbcUrl, username, password);
        // 查询图书数据（假设图书表名为book，包含id、title、author字段）
        String sql = "SELECT id, title, author FROM book";
        stmt = conn.createStatement();
        rs = stmt.executeQuery(sql);

        // 将结果集转换为List<Map>以便JSTL遍历
        ResultSetMetaData metaData = rs.getMetaData();
        int columnCount = metaData.getColumnCount();
        while (rs.next()) {
            Map<String, Object> book = new HashMap<>();
            for (int i = 1; i <= columnCount; i++) {
                book.put(metaData.getColumnName(i), rs.getObject(i));
            }
            bookList.add(book);
        }

        // 将图书列表存入request作用域
        request.setAttribute("books", bookList);

    } catch (ClassNotFoundException e) {
        e.printStackTrace();
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        // 关闭数据库资源
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<form action="newBooksave.jsp" method="post">
    <table>
        <tr>
            <td>图书：</td>
            <td>
                <select name="bookId" required>
                    <option value="">请选择图书</option>
                    <c:forEach items="${books}" var="book">
                        <option value="${book.id}">
                                ${book.title} (作者：${book.author})
                        </option>
                    </c:forEach>
                </select>
            </td>
        </tr>
        <!-- 其他表单字段保持不变 -->
        <tr>
            <td>出版日期：</td>
            <td><input type="date" name="publishDate" required></td>
        </tr>
        <tr>
            <td>到货日期：</td>
            <td><input type="date" name="arrivalDate" required></td>
        </tr>
        <tr>
            <td>出版社：</td>
            <td><input type="text" name="publisher" required></td>
        </tr>
        <tr>
            <td>是否促销：</td>
            <td>
                <input type="radio" name="isPromoted" value="true" checked> 是
                <input type="radio" name="isPromoted" value="false"> 否
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="保存">
                <input type="button" value="返回" onclick="history.back()">
            </td>
        </tr>
    </table>
</form>
</body>
</html>