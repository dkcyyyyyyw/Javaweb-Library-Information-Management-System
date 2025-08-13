<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>新增图书</title>
</head>
<body>
<h1>新增图书</h1>

<%
    // 数据库连接参数（建议从配置文件读取，保持与参考代码一致的参数格式）
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC&useUnicode=true&characterEncoding=utf8";
    String username = "root";
    String password = "123456";

    Connection conn = null;
    PreparedStatement pstmt = null; // 使用预编译语句替代Statement
    ResultSet rs = null;
    List<Map<String, Object>> categoryList = new ArrayList<>();

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        // 使用预编译语句查询分类数据（防止SQL注入）
        String sql = "SELECT id, category_name AS categoryName FROM book_category";
        pstmt = conn.prepareStatement(sql);
        rs = pstmt.executeQuery();

        // 直接通过列名获取数据（无需遍历ResultSetMetaData）
        while (rs.next()) {
            Map<String, Object> category = new HashMap<>();
            category.put("id", rs.getInt("id"));
            category.put("categoryName", rs.getString("categoryName")); // 保持原别名驼峰命名
            categoryList.add(category);
        }

        request.setAttribute("categories", categoryList);

    } catch (ClassNotFoundException e) {
        e.printStackTrace();
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        // 统一资源关闭顺序（ResultSet → Statement → Connection）
        try { if (rs != null) rs.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (pstmt != null) pstmt.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
    }
%>

<form action="booksave.jsp" method="post">
    <table>
        <tr>
            <td>书名：</td>
            <td><input type="text" name="title" required></td>
        </tr>
        <tr>
            <td>作者：</td>
            <td><input type="text" name="author" required></td>
        </tr>
        <tr>
            <td>ISBN：</td>
            <td><input type="text" name="isbn" required></td>
        </tr>
        <tr>
            <td>价格：</td>
            <td><input type="number" name="price" step="0.01" required></td>
        </tr>
        <tr>
            <td>分类：</td>
            <td>
                <select name="categoryId" required>
                    <option value="">请选择分类</option>
                    <!-- 恢复驼峰命名（与Java代码中存入的键名一致） -->
                    <c:forEach items="${categories}" var="category">
                        <option value="${category.id}">${category.categoryName}</option>
                    </c:forEach>
                </select>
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