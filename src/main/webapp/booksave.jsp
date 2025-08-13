<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    // 获取表单数据
    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String isbn = request.getParameter("isbn");
    double price = Double.parseDouble(request.getParameter("price"));
    long categoryId = Long.parseLong(request.getParameter("categoryId"));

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
        String sql = "INSERT INTO book (title, author, isbn, price, category_id) VALUES (?, ?, ?, ?, ?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, title);
        stmt.setString(2, author);
        stmt.setString(3, isbn);
        stmt.setDouble(4, price);
        stmt.setLong(5, categoryId);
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