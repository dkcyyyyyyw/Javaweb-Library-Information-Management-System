<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
  request.setCharacterEncoding("UTF-8");

  // 获取表单数据
  long bookId = Long.parseLong(request.getParameter("bookId"));
  String publishDateStr = request.getParameter("publishDate");
  String arrivalDateStr = request.getParameter("arrivalDate");
  String publisher = request.getParameter("publisher");
  boolean isPromoted = Boolean.parseBoolean(request.getParameter("isPromoted"));

  // 转换日期格式
  DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
  LocalDate publishDate = LocalDate.parse(publishDateStr, formatter);
  LocalDate arrivalDate = LocalDate.parse(arrivalDateStr, formatter);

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
    String sql = "INSERT INTO new_book (book_id, publish_date, arrival_date, publisher, is_promoted) " +
            "VALUES (?, ?, ?, ?, ?)";
    stmt = conn.prepareStatement(sql);
    stmt.setLong(1, bookId);
    stmt.setString(2, publishDate.toString());
    stmt.setString(3, arrivalDate.toString());
    stmt.setString(4, publisher);
    stmt.setBoolean(5, isPromoted);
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