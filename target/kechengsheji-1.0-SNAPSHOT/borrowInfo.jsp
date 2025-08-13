<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>借阅信息管理</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .error { color: red; text-align: center; }
        .empty { text-align: center; }
    </style>
</head>
<body>
<h2>借阅信息管理</h2>
<table>
    <tr>
        <th>用户ID</th>
        <th>姓名</th>
        <th>用户名</th>
        <th>书籍名称</th>
        <th>借阅时间</th>
        <th>归还时间</th>
    </tr>
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        boolean hasError = false;
        String errorMessage = "";

        try {
            // 加载数据库驱动
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 建立数据库连接
            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai",
                    "root", "123456");

            // 创建SQL查询语句，修正表别名和字段映射
            String sql = "SELECT " +
                    "u.studentId AS student_id, " +
                    "u.name AS name, " +
                    "u.username AS username, " +
                    "bk.title AS title, " +
                    "b.borrow_date AS borrow_date, " +
                    "b.return_date AS return_date " +
                    "FROM borrow_records b " +
                    "LEFT JOIN user u ON b.student_id = u.id " +  // 修改关联条件为 b.student_id = u.id
                    "LEFT JOIN book bk ON b.book_id = bk.id";

            // 使用PreparedStatement防止SQL注入
            pstmt = conn.prepareStatement(sql);

            // 执行查询
            rs = pstmt.executeQuery();

            // 检查是否有结果
            boolean hasRecords = rs.next();

            if (hasRecords) {
                // 有记录，处理并显示
                do {
                    String studentId = rs.getString("student_id");
                    String name = rs.getString("name");
                    String username = rs.getString("username");
                    String bookTitle = rs.getString("title");

                    // 处理日期字段
                    Timestamp borrowTimestamp = rs.getTimestamp("borrow_date");
                    Timestamp returnTimestamp = rs.getTimestamp("return_date");

                    // 格式化日期
                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                    String borrowDateStr = borrowTimestamp != null ? dateFormat.format(borrowTimestamp) : "";
                    String returnDateStr = returnTimestamp != null ? dateFormat.format(returnTimestamp) : "未归还";
    %>
    <tr>
        <td><%= studentId %></td>
        <td><%= name != null ? name : "未知" %></td>
        <td><%= username != null ? username : "未知" %></td>
        <td><%= bookTitle != null ? bookTitle : "未知" %></td>
        <td><%= borrowDateStr %></td>
        <td><%= returnDateStr %></td>
    </tr>
    <%
        } while (rs.next());
    } else {
        // 无记录，显示提示
    %>
    <tr>
        <td colspan="6" class="empty">没有找到任何借阅记录</td>
    </tr>
    <%
        }
    } catch (ClassNotFoundException e) {
        // 驱动加载失败
        hasError = true;
        errorMessage = "数据库驱动加载失败: " + e.getMessage();
    %>
    <tr>
        <td colspan="6" class="error"><%= errorMessage %></td>
    </tr>
    <%
    } catch (SQLException e) {
        // SQL执行错误
        hasError = true;
        errorMessage = "SQL执行错误: " + e.getMessage();
    %>
    <tr>
        <td colspan="6" class="error"><%= errorMessage %></td>
    </tr>
    <%
        // 打印SQL错误详细信息
        System.err.println("SQL State: " + e.getSQLState());
        System.err.println("Error Code: " + e.getErrorCode());
        e.printStackTrace();
    } catch (Exception e) {
        // 其他错误
        hasError = true;
        errorMessage = "发生错误: " + e.getMessage();
    %>
    <tr>
        <td colspan="6" class="error"><%= errorMessage %></td>
    </tr>
    <%
        } finally {
            // 关闭资源
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        // 如果有错误，显示错误日志
        if (hasError) {
    %>
    <div class="error" style="margin-top: 20px;">
        <strong>错误详情:</strong>
        <pre style="text-align: left; white-space: pre-wrap; margin: 10px; padding: 10px; background-color: #f8f8f8; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;"><%= errorMessage %></pre>
    </div>
    <%
        }
    %>
</table>
</body>
</html>