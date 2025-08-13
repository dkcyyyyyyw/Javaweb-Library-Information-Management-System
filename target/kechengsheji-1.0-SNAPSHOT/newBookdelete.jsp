<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除新书信息</title>
    <style>
        /* 样式保持不变 */
    </style>
</head>
<body>
<div class="container">
    <h1>确认删除新书信息</h1>

    <%-- 主要修改点1：优化参数获取逻辑 --%>
    <%
        // 修改点：支持多种参数名称
        String bookId = request.getParameter("book.id");
        if(bookId == null || bookId.isEmpty()) {
            bookId = request.getParameter("id"); // 尝试其他常见参数名
        }

        System.out.println("获取到的图书ID参数值为: " + bookId);
        String errorMessage = "";
        String bookTitle = null;
        java.sql.Timestamp publishDate = null;

        if (bookId == null || bookId.trim().isEmpty()) {
            errorMessage = "错误：缺少图书ID参数，请从正确的图书列表页面进入删除操作。";
        } else {
            try {
                // 修改点：显式加载数据库驱动
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (
                        Connection conn = DriverManager.getConnection(
                                "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8",
                                "root", "123456");
                        PreparedStatement pstmt = conn.prepareStatement(
                                "SELECT b.title, nb.publish_date FROM new_book nb JOIN book b ON nb.book_id = b.id WHERE nb.book_id =?")
                ) {
                    pstmt.setInt(1, Integer.parseInt(bookId.trim()));
                    try (ResultSet rs = pstmt.executeQuery()) {
                        if (rs.next()) {
                            bookTitle = rs.getString("title");
                            publishDate = rs.getTimestamp("publish_date");
                        } else {
                            errorMessage = "错误：未找到ID为[" + bookId + "]的新书记录";
                        }
                    }
                }
            } catch (NumberFormatException e) {
                errorMessage = "错误：图书ID必须为有效数字";
            } catch (SQLException e) {
                errorMessage = "数据库错误：" + e.getMessage();
                e.printStackTrace();
            } catch (ClassNotFoundException e) {
                errorMessage = "数据库驱动加载失败：" + e.getMessage();
            } catch (Exception e) {
                errorMessage = "系统错误：" + e.getMessage();
            }
        }

        // 将数据存储到request作用域
        request.setAttribute("bookTitle", bookTitle);
        request.setAttribute("publishDate", publishDate);
        request.setAttribute("errorMessage", errorMessage);
    %>

    <%-- 错误信息显示 --%>
    <c:if test="${not empty errorMessage}">
        <div class="error">${errorMessage}</div>
        <div class="actions">
            <a href="adminHome.jsp">返回图书列表</a>
        </div>
    </c:if>

    <%-- 确认删除表单 --%>
    <c:if test="${not empty bookTitle}">
        <div class="book-info">
            <p>您确定要删除新书 <strong>${bookTitle}</strong>（出版日期：<fmt:formatDate value="${publishDate}" pattern="yyyy-MM-dd"/>）吗？</p>
            <p>该操作只会删除新书标记，图书基础信息不会被删除。</p>
        </div>
        <div class="actions">
            <form action="newBookprocessDelete.jsp" method="post">
                <input type="hidden" name="book.id" value="<%= bookId %>">
                <button type="submit">确认删除</button>
                <a href="adminHome.jsp">取消</a>
            </form>
        </div>
    </c:if>
</div>
</body>
</html>