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
    <title>图书库存信息</title>
</head>
<body>
<h1>图书库存信息</h1>
<a href="bookInventoryadd.jsp">新增库存</a>

<%-- 数据库连接与数据查询 --%>
<%
    // 数据库连接参数（移除了不兼容的characterEncoding参数）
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
        // 获取连接
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);

        // 多表查询语句（库存表 inventory 关联图书表 book 和书库表 library）
        String sql = "SELECT " +
                "i.id, " +
                "b.title AS book_title, " +
                "l.library_name AS library_name, " +
                "i.stock_quantity, " +
                "i.available_quantity, " +
                "i.shelf_location " +
                "FROM book_inventory i " +
                "JOIN book b ON i.book_id = b.id " +
                "JOIN library l ON i.library_id = l.id"; // 假设通过book_id和library_id关联表

        // 创建预编译语句（防止SQL注入）
        pstmt = conn.prepareStatement(sql);
        // 执行查询
        rs = pstmt.executeQuery();

        // 将结果转换为JSTL可用的List（模拟嵌套对象结构）
        List<Map<String, Object>> inventories = new ArrayList<>();
        while (rs.next()) {
            Map<String, Object> inventory = new HashMap<>();
            // 库存表字段
            inventory.put("id", rs.getInt("id"));
            inventory.put("stockQuantity", rs.getInt("stock_quantity"));
            inventory.put("availableQuantity", rs.getInt("available_quantity"));
            inventory.put("shelfLocation", rs.getString("shelf_location"));
            // 关联的图书对象
            Map<String, Object> book = new HashMap<>();
            book.put("title", rs.getString("book_title"));
            inventory.put("book", book);
            // 关联的书库对象
            Map<String, Object> library = new HashMap<>();
            library.put("libraryName", rs.getString("library_name"));
            inventory.put("library", library);
            // 添加到列表
            inventories.add(inventory);
        }

        // 将数据存入请求作用域
        request.setAttribute("inventories", inventories);

    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
        // 可添加错误提示页面跳转
    } finally {
        // 关闭资源
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<table border="1">
    <tr>
        <th>ID</th>
        <th>书名</th>
        <th>书库</th>
        <th>库存数量</th>
        <th>可用数量</th>
        <th>书架位置</th>
        <th>操作</th>
    </tr>
    <c:forEach items="${inventories}" var="inventory">
        <tr>
            <td>${inventory.id}</td>
            <td>${inventory.book.title}</td>
            <td>${inventory.library.libraryName}</td>
            <td>${inventory.stockQuantity}</td>
            <td>${inventory.availableQuantity}</td>
            <td>${inventory.shelfLocation}</td>
            <td>
                <a href="bookInventoryedit.jsp?id=${inventory.id}">编辑</a>
                <a href="bookInventorydelete.jsp?id=${inventory.id}">删除</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>