<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    String url = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC";
    String username = "root";
    String password = "123456";

    try (Connection conn = DriverManager.getConnection(url, username, password);
         PreparedStatement stmt = conn.prepareStatement(
                 "INSERT INTO book_inventory (book_id, library_id, stock_quantity, available_quantity, shelf_location) " +
                         "VALUES (?, ?, ?, ?, ?)")) {

        stmt.setInt(1, Integer.parseInt(request.getParameter("bookId")));
        stmt.setInt(2, Integer.parseInt(request.getParameter("libraryId")));
        stmt.setInt(3, Integer.parseInt(request.getParameter("stockQuantity")));
        stmt.setInt(4, Integer.parseInt(request.getParameter("availableQuantity")));
        stmt.setString(5, request.getParameter("shelfLocation"));

        stmt.executeUpdate();
        response.sendRedirect("adminHome.jsp"); // 重定向到库存列表页

    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().println("保存失败：" + e.getMessage());
    }
%>