<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑库存信息</title>
    <style>
        .error-box {
            color: red;
            margin-bottom: 15px;
            border: 1px solid #ffcccc;
            padding: 10px;
            background-color: #ffeeee;
        }
        .form-table {
            border-collapse: collapse;
            width: 500px;
            margin-top: 20px;
        }
        .form-table td {
            padding: 10px;
            border: 1px solid #ddd;
        }
        .form-input {
            width: 200px;
            padding: 5px;
        }
        .btn-submit {
            padding: 5px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
        .btn-cancel {
            padding: 5px 20px;
            background-color: #f44336;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>
<h1>编辑库存信息</h1>

<%
    // 初始化变量
    int inventoryId = 0;
    Map<String, Object> inventory = new HashMap<>();
    List<Map<String, Object>> books = new ArrayList<>();
    List<Map<String, Object>> libraries = new ArrayList<>();
    String errorMsg = null;

    // 获取库存ID参数
    String idParam = request.getParameter("id");
    if (idParam != null && !idParam.isEmpty()) {
        try {
            inventoryId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            errorMsg = "库存ID格式错误";
        }
    } else {
        errorMsg = "缺少库存ID参数";
    }

    // 数据库连接参数
    String jdbcUrl = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
    String username = "root";
    String password = "123456";

    // 使用单个数据库连接
    Connection conn = null;
    try {
        // 加载驱动并建立连接
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcUrl, username, password);

        if (errorMsg == null && inventoryId > 0) {
            // 查询库存信息
            String inventorySql = "SELECT id, stock_quantity, available_quantity, " +
                    "shelf_location, book_id, library_id " +
                    "FROM book_inventory WHERE id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(inventorySql)) {
                pstmt.setInt(1, inventoryId);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        inventory.put("id", rs.getInt("id"));
                        inventory.put("stockQuantity", rs.getInt("stock_quantity"));
                        inventory.put("availableQuantity", rs.getInt("available_quantity"));
                        inventory.put("shelfLocation", rs.getString("shelf_location"));
                        inventory.put("bookId", rs.getInt("book_id"));
                        inventory.put("libraryId", rs.getInt("library_id"));
                    } else {
                        errorMsg = "未找到ID为" + inventoryId + "的库存记录";
                    }
                }
            }
        }

        // 查询图书数据
        String bookSql = "SELECT id, title FROM book";
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(bookSql)) {
            while (rs.next()) {
                Map<String, Object> bookMap = new HashMap<>();
                bookMap.put("id", rs.getInt("id"));
                bookMap.put("title", rs.getString("title"));
                books.add(bookMap);
            }
        }

        // 查询书库数据
        String librarySql = "SELECT id, library_name FROM library";
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(librarySql)) {
            while (rs.next()) {
                Map<String, Object> libraryMap = new HashMap<>();
                libraryMap.put("id", rs.getInt("id"));
                libraryMap.put("libraryName", rs.getString("library_name"));
                libraries.add(libraryMap);
            }
        }

    } catch (ClassNotFoundException e) {
        errorMsg = "数据库驱动加载失败: " + e.getMessage();
    } catch (SQLException e) {
        errorMsg = "数据库操作失败: " + e.getMessage();
    } finally {
        // 确保连接关闭
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                // 忽略关闭异常
            }
        }
    }

    // 设置请求属性
    if (errorMsg != null) {
        request.setAttribute("errorMsg", errorMsg);
    }
    request.setAttribute("inventory", inventory);
    request.setAttribute("books", books);
    request.setAttribute("libraries", libraries);
%>

<%-- 错误信息展示 --%>
<c:if test="${not empty errorMsg}">
    <div class="error-box">
            ${errorMsg}
    </div>
    <a href="adminHome.jsp" class="btn-cancel">返回库存列表</a>
</c:if>

<%-- 仅当库存ID有效时显示表单 --%>
<c:if test="${not empty inventory.id}">
    <form action="updatebookInventory.do" method="post">
        <input type="hidden" name="id" value="${inventory.id}">
        <table class="form-table">
            <tr>
                <td width="30%">图书：</td>
                <td>
                    <select name="book.id" required class="form-input">
                        <option value="">请选择图书</option>
                        <c:forEach items="${books}" var="book">
                            <option value="${book.id}"
                                ${inventory.bookId == book.id ? 'selected' : ''}>
                                    ${book.title}
                            </option>
                        </c:forEach>
                    </select>
                </td>
            </tr>
            <tr>
                <td>书库：</td>
                <td>
                    <select name="library.id" required class="form-input">
                        <option value="">请选择书库</option>
                        <c:forEach items="${libraries}" var="library">
                            <option value="${library.id}"
                                ${inventory.libraryId == library.id ? 'selected' : ''}>
                                    ${library.libraryName}
                            </option>
                        </c:forEach>
                    </select>
                </td>
            </tr>
            <tr>
                <td>库存数量：</td>
                <td>
                    <input type="number" name="stockQuantity"
                           value="${inventory.stockQuantity}"
                           min="0" required class="form-input">
                </td>
            </tr>
            <tr>
                <td>可用数量：</td>
                <td>
                    <input type="number" name="availableQuantity"
                           value="${inventory.availableQuantity}"
                           min="0" required class="form-input">
                </td>
            </tr>
            <tr>
                <td>书架位置：</td>
                <td>
                    <input type="text" name="shelfLocation"
                           value="${inventory.shelfLocation}"
                           required class="form-input">
                </td>
            </tr>
            <tr>
                <td colspan="2" align="center">
                    <input type="submit" value="保存" class="btn-submit">
                    <a href="adminHome.jsp" class="btn-cancel">返回列表</a>
                </td>
            </tr>
        </table>
    </form>
</c:if>
</body>
</html>