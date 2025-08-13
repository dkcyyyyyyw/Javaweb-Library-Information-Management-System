<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑图书</title>
</head>
<body>
<h1>编辑图书</h1>

<%
    // 获取URL传递的图书ID
    String bookId = request.getParameter("id");

    // 数据库连接参数
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
    String username = "root";
    String password = "123456";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    List<Map<String, Object>> categoryList = new ArrayList<>();
    Map<String, Object> bookInfo = new HashMap<>(); // 存储图书原有信息

    try {
        // 注册驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        // ------------------- 查询图书原有信息 -------------------
        String bookSql = "SELECT * FROM book WHERE id = " + bookId; // 生产环境需用PreparedStatement防注入
        stmt = conn.createStatement();
        rs = stmt.executeQuery(bookSql);

        if (rs.next()) {
            // 提取图书信息到Map
            bookInfo.put("id", rs.getInt("id"));
            bookInfo.put("title", rs.getString("title"));
            bookInfo.put("author", rs.getString("author"));
            bookInfo.put("isbn", rs.getString("isbn"));
            bookInfo.put("price", rs.getDouble("price"));
            bookInfo.put("categoryId", rs.getInt("category_id"));
        } else {
            out.println("错误：未找到ID为 " + bookId + " 的图书！");
            return;
        }

        // ------------------- 查询分类数据 -------------------
        String categorySql = "SELECT id, category_name FROM book_category";
        stmt = conn.createStatement();
        rs = stmt.executeQuery(categorySql);

        ResultSetMetaData metaData = rs.getMetaData();
        int columnCount = metaData.getColumnCount();

        while (rs.next()) {
            Map<String, Object> row = new HashMap<>();
            for (int i = 1; i <= columnCount; i++) {
                row.put(metaData.getColumnName(i), rs.getObject(i));
            }
            categoryList.add(row);
        }

        // 将数据存入request作用域
        request.setAttribute("categories", categoryList);
        request.setAttribute("book", bookInfo); // 传递图书信息到页面

    } catch (ClassNotFoundException e) {
        e.printStackTrace();
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        // 关闭资源
        try { if(rs != null) rs.close(); } catch(SQLException e) { e.printStackTrace(); }
        try { if(stmt != null) stmt.close(); } catch(SQLException e) { e.printStackTrace(); }
        try { if(conn != null) conn.close(); } catch(SQLException e) { e.printStackTrace(); }
    }
%>

<form action="bookUpdate.jsp" method="post">
    <input type="hidden" name="id" value="${book.id}">
    <table>
        <tr>
            <td>书名：</td>
            <td><input type="text" name="title" value="${book.title}" required></td>
        </tr>
        <tr>
            <td>作者：</td>
            <td><input type="text" name="author" value="${book.author}" required></td>
        </tr>
        <tr>
            <td>ISBN：</td>
            <td><input type="text" name="isbn" value="${book.isbn}" required></td>
        </tr>
        <tr>
            <td>价格：</td>
            <td><input type="number" name="price" value="${book.price}" step="0.01" required></td>
        </tr>
        <tr>
            <td>分类：</td>
            <td>
                <select name="categoryId" required>
                    <c:forEach items="${categories}" var="cat">
                        <!-- 自动选中原有分类 -->
                        <option value="${cat.id}"
                            ${book.categoryId eq cat.id ? 'selected="selected"' : ''}>
                                ${cat.category_name}
                        </option>
                    </c:forEach>
                </select>
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="保存">
                <a href="adminHome.jsp">返回列表</a>
            </td>
        </tr>
    </table>
</form>
</body>
</html>