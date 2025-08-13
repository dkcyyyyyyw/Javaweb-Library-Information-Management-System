<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>更新结果</title>
</head>
<body>
<h1>更新结果</h1>
<%
    // 设置响应编码
    response.setCharacterEncoding("UTF-8");
    // 获取参数（需根据实际业务调整）
    String bookId = request.getParameter("id");
    String publishDate = request.getParameter("publishDate");
    String arrivalDate = request.getParameter("arrivalDate");
    String publisher = request.getParameter("publisher");
    String isPromotedStr = request.getParameter("isPromoted");
    boolean isPromoted = false;
    if (isPromotedStr != null && "true".equalsIgnoreCase(isPromotedStr)) {
        isPromoted = true;
    }

    // 检查必要参数
    if (bookId == null || bookId.isEmpty() || publishDate == null || publishDate.isEmpty() ||
            arrivalDate == null || arrivalDate.isEmpty() || publisher == null || publisher.isEmpty()) {
        out.println("错误：缺少必要参数！");
        return;
    }

    Connection conn = null;
    PreparedStatement pstmt = null;
    int rowsAffected = 0;

    try {
        // 数据库连接参数
        String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
        String dbUsername = "root";
        String dbPassword = "123456";

        // 加载驱动并建立连接
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, dbUsername, dbPassword);

        // 开启事务
        conn.setAutoCommit(false);

        // 使用预编译语句更新新书信息
        String sql = "UPDATE new_book " +
                "SET publish_date = ?, arrival_date = ?, publisher = ?, is_promoted = ? " +
                "WHERE book_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, publishDate);
        pstmt.setString(2, arrivalDate);
        pstmt.setString(3, publisher);
        pstmt.setBoolean(4, isPromoted);
        pstmt.setString(5, bookId);

        // 执行更新
        rowsAffected = pstmt.executeUpdate();

        // 提交事务
        conn.commit();

    } catch (ClassNotFoundException e) {
        out.println("错误：未找到数据库驱动，请检查依赖！");
        e.printStackTrace();
    } catch (SQLException e) {
        // 回滚事务
        try { if (conn != null) conn.rollback(); } catch (SQLException ex) { }
        out.println("数据库错误：" + e.getMessage());
        e.printStackTrace();
        return;
    } finally {
        // 关闭资源
        try { if (pstmt != null) pstmt.close(); } catch (SQLException ex) { }
        try { if (conn != null) conn.close(); } catch (SQLException ex) { }
    }

    // 输出结果
    if (rowsAffected > 0) {
        out.println("更新成功！<a href='adminHome.jsp'>返回</a>");
    } else {
        out.println("更新失败：未找到对应记录或数据未修改！");
        out.println("<a href='javascript:history.back()'>返回上一页</a>");
    }
%>
</body>
</html>