<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑图书分类</title>
</head>
<body>
<h1>编辑图书分类</h1>

<%-- 使用预编译语句防止SQL注入 --%>
<%
    String id = request.getParameter("id");
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    String categoryName = "";
    String description = "";

    try {
        // 数据库连接参数（建议从配置文件读取）
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC&useUnicode=true&characterEncoding=utf8";
        String dbUsername = "root";
        String dbPassword = "123456";

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);

        // 使用预编译语句
        String sql = "SELECT category_name, description FROM book_category WHERE id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, id);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            categoryName = rs.getString("category_name");
            description = rs.getString("description");
        } else {
            out.println("分类不存在！");
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // 统一关闭资源方法（可提取为工具类）
        try { if (rs != null) rs.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (pstmt != null) pstmt.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
    }
%>

<form action="categoryUpdate.jsp" method="post">
    <input type="hidden" name="id" value="<%= id != null ? id : "" %>">
    <table>
        <tr>
            <td>分类名称：</td>
            <td>
                <input type="text"
                       name="categoryName"
                       value="<%= categoryName %>" required>
            </td>
        </tr>
        <tr>
            <td>描述：</td>
            <td>
                <textarea name="description"><%= description != null ? description : "" %></textarea>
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
</body>
</html>