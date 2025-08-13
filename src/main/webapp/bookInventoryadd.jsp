<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>新增图书库存</title>
</head>
<body>
<h1>新增图书库存</h1>

<%
    // 数据库连接参数
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
    String username = "root";
    String password = "123456";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    List<Map<String, Object>> books = new ArrayList<>();
    List<Map<String, Object>> libraries = new ArrayList<>();

    try {
        // 注册驱动
        Class.forName("com.mysql.cj.jdbc.Driver");

        // 建立数据库连接
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        // 查询图书数据
        String bookSql = "SELECT id, title, isbn FROM book";
        stmt = conn.createStatement();
        rs = stmt.executeQuery(bookSql);

        // 处理图书结果集
        ResultSetMetaData bookMeta = rs.getMetaData();
        int bookColumnCount = bookMeta.getColumnCount();

        // 使用Java的while循环处理结果集（不是JSTL标签）
        while (rs.next()) {
            Map<String, Object> book = new HashMap<>();
            for (int i = 1; i <= bookColumnCount; i++) {
                book.put(bookMeta.getColumnName(i), rs.getObject(i));
            }
            books.add(book);
        }
        rs.close();

        // 查询书库数据
        String librarySql = "SELECT id, library_name FROM library";
        stmt = conn.createStatement(); // 重新创建Statement对象
        rs = stmt.executeQuery(librarySql);

        // 处理书库结果集
        ResultSetMetaData libraryMeta = rs.getMetaData();
        int libraryColumnCount = libraryMeta.getColumnCount();

        // 使用Java的while循环处理结果集（不是JSTL标签）
        while (rs.next()) {
            Map<String, Object> library = new HashMap<>();
            for (int i = 1; i <= libraryColumnCount; i++) {
                library.put(libraryMeta.getColumnName(i), rs.getObject(i));
            }
            libraries.add(library);
        }

        // 将数据存入Request作用域
        request.setAttribute("books", books);
        request.setAttribute("libraries", libraries);

    } catch (ClassNotFoundException e) {
        request.setAttribute("errorMsg", "数据库驱动加载失败：" + e.getMessage());
    } catch (SQLException e) {
        request.setAttribute("errorMsg", "数据库操作失败：" + e.getMessage());
    } finally {
        // 关闭数据库资源
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<%-- 错误信息展示 --%>
<c:if test="${not empty errorMsg}">
    <div style="color: red; margin-bottom: 15px;">
            ${errorMsg}
    </div>
</c:if>

<%-- 数据检查 --%>
<c:if test="${empty books || empty libraries}">
    <div style="color: red;">
        错误：数据加载失败 -
        <c:if test="${empty books}">图书列表未加载</c:if>
        <c:if test="${not empty books and empty libraries}"> | 书库列表未加载</c:if>
        <c:if test="${empty books and empty libraries}">图书和书库列表均未加载</c:if>
    </div>
</c:if>

<form action="bookInventorysave.jsp" method="post">
    <table>
        <tr>
            <td>图书：</td>
            <td>
                <select name="bookId" required>
                    <option value="">请选择图书</option>
                    <!-- 使用JSTL的forEach标签遍历图书列表 -->
                    <c:forEach items="${books}" var="book">
                        <option value="${book.id}">
                                ${book.title} (ISBN: ${book.isbn})
                        </option>
                    </c:forEach>
                </select>
            </td>
        </tr>
        <tr>
            <td>书库：</td>
            <td>
                <select name="libraryId" required>
                    <option value="">请选择书库</option>
                    <!-- 使用JSTL的forEach标签遍历书库列表 -->
                    <c:forEach items="${libraries}" var="library">
                        <option value="${library.id}">
                                ${library.library_name}
                        </option>
                    </c:forEach>
                </select>
            </td>
        </tr>
        <tr>
            <td>库存数量：</td>
            <td><input type="number" name="stockQuantity" min="0" required></td>
        </tr>
        <tr>
            <td>可用数量：</td>
            <td><input type="number" name="availableQuantity" min="0" required></td>
        </tr>
        <tr>
            <td>书架位置：</td>
            <td><input type="text" name="shelfLocation" required></td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="保存">
                <input type="button" value="返回" onclick="history.back()">
            </td>
        </tr>
    </table>
</form>
</body>
</html>