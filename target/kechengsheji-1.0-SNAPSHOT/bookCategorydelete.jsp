<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %> <!-- 添加数据库操作所需类 -->
<!DOCTYPE html>
<html>
<head>
    <title>删除图书分类</title>
</head>
<body>
<h1>确认删除</h1>

<%-- 从URL参数获取分类ID --%>
<%
    String id = request.getParameter("id");
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        // 数据库连接参数（需根据实际情况修改）
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
        String dbUsername = "root";
        String dbPassword = "123456";

        // 注册驱动并获取连接
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);
        stmt = conn.createStatement();

        // 查询要删除的分类信息
        String sql = "SELECT category_name FROM book_category WHERE id=" + id;
        rs = stmt.executeQuery(sql);

        // 将分类名称存入请求作用域
        if (rs.next()) {
            request.setAttribute("categoryName", rs.getString("category_name"));
        } else {
            out.println("分类不存在！");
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

<%-- 显示分类名称并传递ID --%>
<c:if test="${not empty categoryName}">
    <p>您确定要删除分类 "${categoryName}" 吗？</p>
    <form action="categoryDelete.jsp" method="post">
        <input type="hidden" name="id" value="<%=id%>"> <!-- 使用JSP脚本获取ID -->
        <input type="submit" value="确认删除">
        <a href="adminHome.jsp">取消</a>
    </form>
</c:if>

</body>
</html>