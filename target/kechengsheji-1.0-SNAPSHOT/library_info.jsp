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
    <title>书库信息</title>
</head>
<body>
<h1>书库信息</h1>
<a href="libraryadd.jsp">新增书库</a>

<%-- 数据库连接与数据查询 --%>
<%
    // 数据库连接参数（需根据实际情况修改）
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
    String dbUsername = "root";
    String dbPassword = "123456";

    // 初始化JDBC对象
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        // 注册驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        // 获取连接
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);
        // 创建Statement
        stmt = conn.createStatement();

        // 查询书库信息（假设书库表为library）
        String sql = "SELECT id, library_name, location FROM library";

        // 执行查询
        rs = stmt.executeQuery(sql);

        // 将结果转换为JSTL可用的List<Map>
        List<Map<String, Object>> libraries = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> library = new HashMap<>();
            library.put("id", rs.getInt("id"));
            library.put("libraryName", rs.getString("library_name"));
            library.put("location", rs.getString("location"));
            libraries.add(library);
        }

        // 将数据存入请求作用域
        request.setAttribute("libraries", libraries);

    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
        // 可添加错误提示页面跳转
    } finally {
        // 关闭资源
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<table border="1">
    <tr>
        <th>ID</th>
        <th>书库名称</th>
        <th>位置</th>
        <th>操作</th>
    </tr>
    <c:forEach items="${libraries}" var="library">
        <tr>
            <td>${library.id}</td>
            <td>${library.libraryName}</td>
            <td>${library.location}</td>
            <td>
                <a href="libraryedit.jsp?id=${library.id}">编辑</a>
                <a href="librarydelete.jsp?id=${library.id}">删除</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>