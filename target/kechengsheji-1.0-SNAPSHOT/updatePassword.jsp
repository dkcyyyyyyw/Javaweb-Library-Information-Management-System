<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>密码修改结果</title>
    <script>
        function showSuccessMessage() {
            alert("修改密码成功");
            window.location.href = "login.jsp";
        }

        function showErrorMessage(message) {
            alert("修改密码失败: " + message);
            window.history.back();
        }
    </script>
</head>
<body>
<%
    request.setCharacterEncoding("UTF-8"); // 设置请求字符编码为UTF-8，防止乱码影响查询
    String username = request.getParameter("username");
    String newPassword = request.getParameter("newPassword");

    if (username == null || newPassword == null || username.isEmpty() || newPassword.isEmpty()) {
%>
<script>showErrorMessage("参数错误");</script>
<%
        return;
    }

    Connection conn = null;
    PreparedStatement stmt = null;

    try {
        // 加载数据库驱动
        Class.forName("com.mysql.cj.jdbc.Driver");

        // 获取数据库连接，实际使用时请替换为你的数据库信息
        String url = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8"; // 添加字符编码设置
        String dbUser = "root";
        String dbPassword = "123456";
        conn = DriverManager.getConnection(url, dbUser, dbPassword);
        conn.setAutoCommit(false); // 手动管理事务，防止部分操作未提交

        // 更新密码
        String sql = "UPDATE user SET password = ? WHERE username = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, newPassword);
        stmt.setString(2, username);

        int rows = stmt.executeUpdate();
        // 在这里添加日志输出，方便查看影响的行数
        System.out.println("updatePassword.jsp: 密码更新操作影响的行数为：" + rows);

        if (rows > 0) {
            conn.commit(); // 提交事务
%>
<script>showSuccessMessage();</script>
<%
} else {
    // 增加日志输出，方便排查用户不存在的情况
    System.out.println("updatePassword.jsp: 未找到匹配的用户，用户名：" + username);
    conn.rollback(); // 回滚事务
%>
<script>showErrorMessage("用户不存在");</script>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
    // 增加日志输出，打印异常信息
    System.err.println("updatePassword.jsp: 数据库操作异常: " + e.getMessage());
    try {
        if (conn != null) {
            conn.rollback(); // 发生异常时回滚事务
        }
    } catch (SQLException ex) {
        ex.printStackTrace();
    }
%>
<script>showErrorMessage("数据库错误");</script>
<%
    } finally {
        // 关闭数据库连接
        try {
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
</body>
</html>