<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>更新结果</title>
</head>
<body>
<h1>更新图书分类</h1>

<%
    // 设置响应编码
    response.setCharacterEncoding("UTF-8");

    // 获取表单参数
    String id = request.getParameter("id");
    String categoryName = request.getParameter("categoryName");
    String description = request.getParameter("description");

    // 检查必要参数
    if (id == null || id.isEmpty() || categoryName == null || categoryName.isEmpty()) {
        out.println("错误：缺少必要参数！");
        return;
    }

    Connection conn = null;
    PreparedStatement pstmt = null;
    int rowsAffected = 0;

    try {
        // 数据库连接参数
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC&useUnicode=true&characterEncoding=utf8";
        String dbUsername = "root";
        String dbPassword = "123456";

        // 加载驱动并建立连接
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);

        // 开启事务
        conn.setAutoCommit(false);

        // 使用预编译语句更新分类
        String sql = "UPDATE book_category " +
                "SET category_name = ?, description = ? " +
                "WHERE id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, categoryName);
        pstmt.setString(2, description);
        pstmt.setString(3, id);

        // 执行更新
        rowsAffected = pstmt.executeUpdate();

        // 提交事务
        conn.commit();

    } catch (Exception e) {
        // 回滚事务
        try { if (conn != null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }

        out.println("更新失败：" + e.getMessage());
        e.printStackTrace();
        return;
    } finally {
        // 关闭资源
        try { if (pstmt != null) pstmt.close(); } catch (SQLException ex) { ex.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
    }

    // 输出结果
    if (rowsAffected > 0) {
        out.println("分类更新成功！");
        out.println("<a href='adminHome.jsp'>返回分类列表</a>");
    } else {
        out.println("更新失败：未找到对应分类或数据未修改！");
        out.println("<a href='javascript:history.back()'>返回上一页</a>");
    }
%>
</body>
</html>