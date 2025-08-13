<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>更新结果</title>
</head>
<body>
<h1>更新图书信息</h1>

<%
    response.setCharacterEncoding("UTF-8");
    String id = request.getParameter("id");
    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String isbn = request.getParameter("isbn");
    String price = request.getParameter("price");
    String categoryId = request.getParameter("categoryId");

    if (id == null || id.isEmpty() || title == null || title.isEmpty() ||
    author == null || author.isEmpty() || isbn == null || isbn.isEmpty() ||
    price == null || price.isEmpty() || categoryId == null || categoryId.isEmpty()) {
    out.println("错误：缺少必要参数！");
    return;
    }

    Connection conn = null;
    PreparedStatement pstmt = null;
    int rowsAffected = 0;

    try {
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
    String dbUsername = "root";
    String dbPassword = "123456"; // 请替换为实际密码

    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);
    conn.setAutoCommit(false);

    String sql = "UPDATE book " +
    "SET title = ?, author = ?, isbn = ?, price = ?, category_id = ? " +
    "WHERE id = ?";

    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, title);
    pstmt.setString(2, author);
    pstmt.setString(3, isbn);
    pstmt.setDouble(4, Double.parseDouble(price));
    pstmt.setString(5, categoryId); // 直接使用字符串类型（数据库字段若为INT会自动转换）
    pstmt.setString(6, id);

    rowsAffected = pstmt.executeUpdate();
    conn.commit();

    } catch (ClassNotFoundException e) {
    out.println("错误：未找到数据库驱动，请检查依赖！");
    e.printStackTrace();
    } catch (SQLException e) {
    try { if (conn != null) conn.rollback(); } catch (SQLException ex) { }
    out.println("数据库错误：" + e.getMessage());
    if (e.getMessage().contains("Connection refused")) {
    out.println("提示：请检查数据库服务是否启动，或连接参数是否正确！");
    }
    e.printStackTrace();
    return;
    } catch (Exception e) {
    try { if (conn != null) conn.rollback(); } catch (SQLException ex) { }
    out.println("更新失败：" + e.getMessage());
    e.printStackTrace();
    return;
    } finally {
    try { if (pstmt != null) pstmt.close(); } catch (SQLException ex) { }
    try { if (conn != null) conn.close(); } catch (SQLException ex) { }
    }

    if (rowsAffected > 0) {
    out.println("图书信息更新成功！");
    out.println("<a href='adminHome.jsp'>返回图书列表</a>");
    } else {
    out.println("更新失败：未找到对应图书或数据未修改！");
    out.println("<a href='javascript:history.back()'>返回上一页</a>");
    }
%>
</body>
</html>