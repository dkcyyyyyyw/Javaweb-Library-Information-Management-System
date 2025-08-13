<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑书库</title>
</head>
<body>
<h1>编辑书库</h1>

<%-- 从URL获取要编辑的书库ID --%>
<%
    String id = request.getParameter("id");
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    String errorMessage = "";

    try {
        // 数据库连接配置（请修改为实际配置）
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8";
        String username = "root";
        String password = "123456";

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        // 查询书库信息
        String sql = "SELECT library_name, location FROM library WHERE id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, Integer.parseInt(id));
        rs = pstmt.executeQuery();

        if (rs.next()) {
            // 将查询结果存入请求作用域
            request.setAttribute("libraryName", rs.getString("library_name"));
            request.setAttribute("location", rs.getString("location"));
            request.setAttribute("id", id);
        } else {
            errorMessage = "错误：未找到ID为[" + id + "]的书库记录";
        }

    } catch (NumberFormatException e) {
        errorMessage = "错误：书库ID必须为有效数字";
    } catch (SQLException e) {
        errorMessage = "数据库错误：" + e.getMessage();
        e.printStackTrace();
    } catch (Exception e) {
        errorMessage = "系统错误：" + e.getMessage();
        e.printStackTrace();
    } finally {
        // 关闭数据库资源
        try { if (rs != null) rs.close(); } catch (SQLException ex) {}
        try { if (pstmt != null) pstmt.close(); } catch (SQLException ex) {}
        try { if (conn != null) conn.close(); } catch (SQLException ex) {}
    }
%>

<%-- 显示错误信息 --%>
<c:if test="${not empty errorMessage}">
    <div style="color: red;">${errorMessage}</div>
    <a href="adminHome.jsp">返回书库列表</a>
</c:if>

<%-- 显示编辑表单 --%>
<c:if test="${not empty id}">
    <form action="update.do" method="post">
        <input type="hidden" name="id" value="${id}">
        <table>
            <tr>
                <td>书库名称：</td>
                <td><input type="text" name="libraryName" value="${libraryName}" required></td>
            </tr>
            <tr>
                <td>位置：</td>
                <td><input type="text" name="location" value="${location}" required></td>
            </tr>
            <tr>
                <td colspan="2">
                    <input type="submit" value="保存">
                    <a href="adminHome.jsp">返回列表</a>
                </td>
            </tr>
        </table>
    </form>
</c:if>

</body>
</html>