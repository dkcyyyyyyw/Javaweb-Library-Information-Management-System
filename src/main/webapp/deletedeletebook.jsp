<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除结果</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 500px;
            margin: 30px auto;
            text-align: center;
        }
        .success {
            color: #4CAF50;
            font-weight: bold;
        }
        .error {
            color: #f44336;
            font-weight: bold;
        }
        a {
            color: #0066cc;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<h1>删除结果</h1>

<%
    // 初始化变量
    String id = request.getParameter("id");
    boolean success = false;
    String message = "";

    // 数据库操作
    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        // 数据库连接参数
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
        String username = "root";
        String password = "123456";

        // 加载驱动并建立连接
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        // 使用预编译语句防止SQL注入
        String sql = "DELETE FROM book WHERE id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, id);

        // 执行删除
        int rows = pstmt.executeUpdate();

        if (rows > 0) {
            success = true;
            message = "图书删除成功！";
        } else {
            message = "未找到指定图书，删除失败！";
        }

    } catch (ClassNotFoundException e) {
        message = "数据库驱动加载失败：" + e.getMessage();
    } catch (SQLException e) {
        message = "数据库操作失败：" + e.getMessage();
    } catch (Exception e) {
        message = "未知错误：" + e.getMessage();
    } finally {
        // 关闭资源
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<p class="<%= success ? "success" : "error" %>"><%= message %></p>

<p><a href="adminHome.jsp">返回图书列表</a></p>
</body>
</html>