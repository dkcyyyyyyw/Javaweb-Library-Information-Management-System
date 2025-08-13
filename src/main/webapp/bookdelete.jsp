<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除图书</title>
    <style>
        /* 样式保持不变 */
        body {
            font-family: Arial, sans-serif;
            max-width: 500px;
            margin: 30px auto;
            padding: 20px;
            text-align: center;
        }
        h1 {
            color: #333;
            margin-bottom: 25px;
        }
        .confirm-box {
            background: #f8f8f8;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        p {
            font-size: 1.1em;
            margin-bottom: 20px;
        }
        .button-group {
            margin-top: 25px;
        }
        button, a {
            padding: 10px 20px;
            margin: 0 5px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
        }
        button {
            background-color: #ff4444;
            color: white;
        }
        a {
            background-color: #666;
            color: white;
        }
        button:hover, a:hover {
            opacity: 0.8;
        }
    </style>
</head>
<body>
<h1>确认删除</h1>

<%-- 从URL参数获取图书ID --%>
<%
    String id = request.getParameter("id");
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        // 数据库连接参数
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
        String dbUsername = "root";
        String dbPassword = "123456";

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);
        stmt = conn.createStatement();

        // 查询图书信息（注意SQL注入风险，生产环境需用PreparedStatement）
        String sql = "SELECT title, author FROM book WHERE id=" + id;
        rs = stmt.executeQuery(sql);

        // 将图书信息存入请求作用域
        if (rs.next()) {
            request.setAttribute("title", rs.getString("title"));
            request.setAttribute("author", rs.getString("author"));
        } else {
            out.println("图书不存在！");
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // 关闭资源
        try { if (rs != null) rs.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (stmt != null) stmt.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
    }
%>

<%-- 显示图书信息并传递ID --%>
<c:if test="${not empty title}">
    <div class="confirm-box">
        <p>您确定要删除图书 <strong>${title}</strong>（作者：${author}）吗？</p>
        <form action="deletedeletebook.jsp" method="post"> <!-- 替换为bookDelete.jsp -->
            <input type="hidden" name="id" value="<%=id%>">
            <div class="button-group">
                <button type="submit">确认删除</button>
                <a href="adminHome.jsp">取消</a>
            </div>
        </form>
    </div>
</c:if>

</body>
</html>