<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除库存信息</title>
</head>
<body>
<h1>确认删除库存信息</h1>

<%
    // 获取库存ID
    String idParam = request.getParameter("id");
    int inventoryId = 0;
    Map<String, Object> inventory = new HashMap<>();
    String errorMsg = null;

    // 数据库连接参数
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
    String username = "root";
    String password = "123456";
    Connection conn = null;

    try {
        if (idParam != null && !idParam.isEmpty()) {
            inventoryId = Integer.parseInt(idParam);

            // 加载数据库驱动
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcUrl, username, password);

            // 查询库存信息及关联的图书、书库信息（使用JOIN）
            String sql = "SELECT " +
                    "i.id, i.stock_quantity, i.available_quantity, " +
                    "b.title AS book_title, " +
                    "l.library_name AS library_name " +
                    "FROM book_inventory i " +
                    "JOIN book b ON i.book_id = b.id " +
                    "JOIN library l ON i.library_id = l.id " +
                    "WHERE i.id = ?";

            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setInt(1, inventoryId);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        inventory.put("id", rs.getInt("id"));
                        inventory.put("stockQuantity", rs.getInt("stock_quantity"));
                        inventory.put("availableQuantity", rs.getInt("available_quantity"));
                        inventory.put("bookTitle", rs.getString("book_title"));
                        inventory.put("libraryName", rs.getString("library_name"));
                    } else {
                        errorMsg = "未找到ID为[" + inventoryId + "]的库存记录";
                    }
                }
            }
        } else {
            errorMsg = "缺少库存ID参数";
        }
    } catch (NumberFormatException e) {
        errorMsg = "库存ID格式错误";
    } catch (ClassNotFoundException | SQLException e) {
        errorMsg = "数据库操作失败：" + e.getMessage();
        e.printStackTrace();
    } finally {
        try { if (conn != null) conn.close(); } catch (SQLException e) {}
    }

    // 设置请求属性
    request.setAttribute("inventory", inventory);
    request.setAttribute("errorMsg", errorMsg);
%>

<%-- 错误处理 --%>
<c:if test="${not empty errorMsg}">
    <div style="color: red;">${errorMsg}</div>
    <a href="adminHome.jsp">返回库存列表</a>
</c:if>

<%-- 显示删除确认信息 --%>
<c:if test="${not empty inventory.id}">
    <p>您确定要删除 <strong>${inventory.bookTitle}</strong> 在 <strong>${inventory.libraryName}</strong> 的库存信息吗？</p>
    <p>当前库存数量：${inventory.stockQuantity}，可用数量：${inventory.availableQuantity}</p>
    <form action="deletebookInventory.do" method="post">
        <input type="hidden" name="id" value="${inventory.id}">
        <input type="submit" value="确认删除" style="background-color: #ff4444; color: white; padding: 5px 15px; border: none; border-radius: 3px; cursor: pointer;">
        <a href="adminHome.jsp" style="margin-left: 15px;">返回列表</a>
    </form>
</c:if>
</body>
</html>