<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>删除结果</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 50px; }
        .message { font-size: 18px; margin-bottom: 20px; }
        .error { color: red; }
        .success { color: green; }
        a {
            display: inline-block;
            padding: 10px 15px;
            background: #666;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>
<%
    // 修改点：支持多种参数名称
    String bookId = request.getParameter("book.id");
    if(bookId == null || bookId.isEmpty()) {
        bookId = request.getParameter("id");
    }

    String errorMessage = "";
    String successMessage = "";

    if (bookId == null || bookId.trim().isEmpty()) {
        errorMessage = "错误：缺少图书ID参数，无法执行删除操作。";
    } else {
        try {
            // 修改点：显式加载数据库驱动
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (
                    Connection conn = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8",
                            "root", "123456");
                    PreparedStatement pstmt = conn.prepareStatement("DELETE FROM new_book WHERE book_id =?")
            ) {
                pstmt.setInt(1, Integer.parseInt(bookId.trim()));
                int rowsAffected = pstmt.executeUpdate();
                if (rowsAffected > 0) {
                    successMessage = "新书标记删除成功！";
                } else {
                    errorMessage = "错误：未找到ID为[" + bookId + "]的新书记录，删除失败。";
                }
            }
        } catch (NumberFormatException e) {
            errorMessage = "错误：图书ID必须为有效数字";
        } catch (SQLException e) {
            errorMessage = "数据库错误：" + e.getMessage();
        } catch (ClassNotFoundException e) {
            errorMessage = "数据库驱动加载失败：" + e.getMessage();
        } catch (Exception e) {
            errorMessage = "系统错误：" + e.getMessage();
        }
    }
%>

<%-- 结果显示 --%>
<div class="message">
    <c:if test="${not empty errorMessage}">
        <p class="error"><%= errorMessage %></p>
    </c:if>
    <c:if test="${not empty successMessage}">
        <p class="success"><%= successMessage %></p>
    </c:if>
    <a href="adminHome.jsp">返回图书列表</a>
</div>
</body>
</html>