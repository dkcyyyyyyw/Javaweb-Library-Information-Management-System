<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>借书操作</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .search-form {
            margin-bottom: 20px;
            padding: 15px;
            background: #f5f5f5;
            border-radius: 5px;
        }
        .search-form label {
            margin-right: 10px;
            font-weight: bold;
        }
        .search-form input[type="text"] {
            padding: 5px;
            margin-right: 15px;
            width: 200px;
        }
        .search-form input[type="submit"] {
            padding: 5px 15px;
            background: #4CAF50;
            color: white;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        .reset-link {
            margin-left: 10px;
            padding: 5px 15px;
            background: #f44336;
            color: white;
            text-decoration: none;
            border-radius: 3px;
        }
        .error-message {
            color: red;
            margin: 10px 0;
            padding: 10px;
            background: #ffeeee;
            border: 1px solid #ffcccc;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .popup {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background-color: white;
            border: 1px solid black;
            padding: 20px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
            z-index: 100;
        }
    </style>
</head>
<body>
<h2 style="text-align: center;">图书借阅管理系统</h2>

<div class="search-form">
    <form action="<%= request.getRequestURI() %>" method="get">
        <label for="bookId">书号:</label>
        <input type="text" id="bookId" name="bookId" placeholder="请输入书号">

        <label for="bookName">书名:</label>
        <input type="text" id="bookName" name="bookName" placeholder="请输入书名">

        <label for="author">作者:</label>
        <input type="text" id="author" name="author" placeholder="请输入作者">

        <input type="submit" value="查询">
        <a href="<%= request.getRequestURI() %>" class="reset-link">重置</a>
    </form>
</div>

<div class="error-message" style="display: none;" id="errorDisplay"></div>

<table>
    <thead>
    <tr>
        <th>书号</th>
        <th>书名</th>
        <th>作者</th>
        <th>价格</th>
        <th>操作</th>
    </tr>
    </thead>
    <tbody>
    <%
        // 数据库连接信息
        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
        String username = "root";
        String password = "123456";

        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        String errorMsg = null;

        try {
            // 加载数据库驱动
            Class.forName(driver);
            // 获取数据库连接
            conn = DriverManager.getConnection(url, username, password);
            stmt = conn.createStatement();

            // 构建SQL查询语句
            String sql = "SELECT id, title, author, price FROM book WHERE 1=1";

            // 获取查询参数
            String bookId = request.getParameter("bookId");
            String bookName = request.getParameter("bookName");
            String author = request.getParameter("author");

            // 动态添加查询条件
            if (bookId != null && !bookId.isEmpty()) {
                sql += " AND id = " + bookId; // 修正列名匹配
            }
            if (bookName != null && !bookName.isEmpty()) {
                sql += " AND title LIKE '%" + bookName + "%'"; // 修正列名匹配
            }
            if (author != null && !author.isEmpty()) {
                sql += " AND author LIKE '%" + author + "%'";
            }

            // 执行查询
            rs = stmt.executeQuery(sql);

            // 检查是否有结果
            if (!rs.isBeforeFirst()) {
                errorMsg = "未找到匹配的图书记录";
            } else {
                // 遍历结果集并输出表格行
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("title");
                    String auth = rs.getString("author");
                    double price = rs.getDouble("price");
    %>
    <tr>
        <td><%= id %></td>
        <td><%= name %></td>
        <td><%= auth %></td>
        <td><%= price %></td>
        <td>
            <button onclick="borrowBook(<%= id %>)">借书</button>
            <button onclick="returnBook(<%= id %>)">还书</button>
        </td>
    </tr>
    <%
                }
            }
        } catch (ClassNotFoundException e) {
            errorMsg = "数据库驱动加载失败: " + e.getMessage();
            e.printStackTrace();
        } catch (SQLException e) {
            errorMsg = "数据库连接失败: " + e.getMessage();
            e.printStackTrace();
        } finally {
            // 关闭数据库资源
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        // 显示错误信息
        if (errorMsg != null) {
    %>
    <tr>
        <td colspan="5" style="text-align: center; color: red;">
            <%= errorMsg %>
        </td>
    </tr>
    <%
        }
    %>
    </tbody>
</table>

<div id="borrowPopup" class="popup">
    <p>借书成功！</p>
    <button onclick="goBack()">返回</button>
</div>

<div id="returnPopup" class="popup">
    <p>还书成功！</p>
    <button onclick="goBack()">返回</button>
</div>

<script>
    function borrowBook(bookId) {
        // 使用fetch API发送借书请求
        fetch('borrowBook.jsp?bookId=' + bookId)
            .then(response => response.text())
            .then(data => {
                if (data.trim() === 'success') {
                    document.getElementById('borrowPopup').style.display = 'block';
                } else {
                    document.getElementById('errorDisplay').textContent = '借书失败: ' + data;
                    document.getElementById('errorDisplay').style.display = 'block';
                }
            })
            .catch(error => {
                document.getElementById('errorDisplay').textContent = '网络错误: ' + error;
                document.getElementById('errorDisplay').style.display = 'block';
            });
    }

    function returnBook(bookId) {
        // 使用fetch API发送还书请求
        fetch('returnBook.jsp?bookId=' + bookId)
            .then(response => response.text())
            .then(data => {
                if (data.trim() === 'success') {
                    document.getElementById('returnPopup').style.display = 'block';
                } else {
                    document.getElementById('errorDisplay').textContent = '还书失败: ' + data;
                    document.getElementById('errorDisplay').style.display = 'block';
                }
            })
            .catch(error => {
                document.getElementById('errorDisplay').textContent = '网络错误: ' + error;
                document.getElementById('errorDisplay').style.display = 'block';
            });
    }

    function goBack() {
        window.location.href = "userHome.jsp"; // 根据实际情况修改
    }
</script>
</body>
</html>