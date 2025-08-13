<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑新书信息</title>
</head>
<body>
<h1>编辑新书信息</h1>
<%
    // 获取URL传递的bookId
    String bookId = request.getParameter("id");
    if (bookId == null || bookId.isEmpty()) {
        out.println("错误：缺少图书ID！");
        return;
    }
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    try {
        // 数据库连接参数
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
        String username = "root";
        String password = "123456";

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        // 预编译查询语句
        String sql = "SELECT b.title, nb.publish_date, nb.arrival_date, nb.publisher, nb.is_promoted " +
                "FROM new_book nb " +
                "JOIN book b ON nb.book_id = b.id " +
                "WHERE nb.book_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, bookId);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            String bookTitle = rs.getString("title");
            java.sql.Date publishDate = rs.getDate("publish_date");
            java.sql.Date arrivalDate = rs.getDate("arrival_date");
            String publisher = rs.getString("publisher");
            boolean isPromoted = rs.getBoolean("is_promoted");

            String publishDateStr = publishDate != null ? publishDate.toString() : "";
            String arrivalDateStr = arrivalDate != null ? arrivalDate.toString() : "";
%>
<form action="bookInfoUpdate.jsp" method="post">
    <input type="hidden" name="id" value="<%= bookId %>">
    <table>
        <tr>
            <td>书名：</td>
            <td><input type="text" name="bookTitle" value="<%= bookTitle %>" readonly></td>
        </tr>
        <tr>
            <td>出版日期：</td>
            <td><input type="date" name="publishDate" value="<%= publishDateStr %>" required></td>
        </tr>
        <tr>
            <td>到货日期：</td>
            <td><input type="date" name="arrivalDate" value="<%= arrivalDateStr %>" required></td>
        </tr>
        <tr>
            <td>出版社：</td>
            <td><input type="text" name="publisher" value="<%= publisher %>" required></td>
        </tr>
        <tr>
            <td>是否促销：</td>
            <td>
                <input type="radio" name="isPromoted" value="true" <%= isPromoted ? "checked" : "" %>> 是
                <input type="radio" name="isPromoted" value="false" <%= !isPromoted ? "checked" : "" %>> 否
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="保存">
                <a href="adminHome.jsp">返回列表</a>
            </td>
        </tr>
    </table>
</form>
<%
        } else {
            out.println("错误：未找到ID为 " + bookId + " 的新书记录！");
        }
    } catch (SQLException e) {
        e.printStackTrace();
        out.println("数据库错误：" + e.getMessage());
    } catch (ClassNotFoundException e) {
        e.printStackTrace();
        out.println("驱动未找到：" + e.getMessage());
    } finally {
        // 关闭资源
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
</body>
</html>