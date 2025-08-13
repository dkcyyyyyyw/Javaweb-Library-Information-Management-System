<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    // 获取表单数据
    String libraryName = request.getParameter("libraryName");
    String location = request.getParameter("location");

    // 数据库连接
    Connection conn = null;
    PreparedStatement stmt = null;
    String url = "jdbc:mysql://localhost:3306/book_management";
    String username = "root";
    String password = "123456";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, username, password);

        // 插入数据
        String sql = "INSERT INTO library (library_name, location) VALUES (?, ?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, libraryName);
        stmt.setString(2, location);
        stmt.executeUpdate();

        response.sendRedirect("adminHome.jsp");
    } catch (Exception e) {
        e.printStackTrace();
        out.println("保存失败：" + e.getMessage());
    } finally {
        try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
        try { if (conn != null) conn.close(); } catch (SQLException e) {}
    }
%>