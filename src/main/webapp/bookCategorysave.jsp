<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.kechengsheji.views.BookCategory" %>
<%
    request.setCharacterEncoding("UTF-8");

    // 获取表单数据
    String categoryName = request.getParameter("categoryName");
    String description = request.getParameter("description");

    // 数据库连接
    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
    String url = "jdbc:mysql://localhost:3306/book_management";
    String username = "root";
    String password = "123456";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, username, password);

        // 插入数据
        String sql = "INSERT INTO book_category (category_name, description) VALUES (?, ?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, categoryName);
        stmt.setString(2, description);
        stmt.executeUpdate();

        // 重定向到列表页
        response.sendRedirect("adminHome.jsp");
    } catch (Exception e) {
        e.printStackTrace();
        out.println("保存失败：" + e.getMessage());
    } finally {
        // 关闭资源
        try { if (rs != null) rs.close(); } catch (SQLException e) {}
        try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
        try { if (conn != null) conn.close(); } catch (SQLException e) {}
    }
%>