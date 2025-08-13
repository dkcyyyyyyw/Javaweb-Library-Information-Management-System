<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Statement" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>个人信息</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .modal {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background-color: white;
            padding: 20px;
            border: 1px solid #ddd;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
            z-index: 1000;
        }
    </style>
</head>
<body>
<%
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    try {
        // 数据库连接信息，需根据实际情况修改
        String url = "jdbc:mysql://localhost:3306/book_management";
        String user = "root";
        String password = "123456";
        conn = DriverManager.getConnection(url, user, password);
        stmt = conn.createStatement();
        // 查询用户信息，适配admin表及对应字段
        String sql = "SELECT username, password FROM admin";
        rs = stmt.executeQuery(sql);
        if (rs.next()) {
            String userName = rs.getString("username");
            String userPassword = rs.getString("password");
%>
<h2>个人信息</h2>
<p>用户名：<%=userName%></p>
<p>密码：<%=userPassword%></p>
<button type="button" onclick="showChangePasswordModal()">修改密码</button>
<div id="changePasswordModal" class="modal">
    <h3>修改密码</h3>
    <label>新密码: <input type="password" id="newPassword" required></label><br>
    <label>确认密码: <input type="password" id="confirmNewPassword" required></label><br>
    <button type="button" onclick="changePassword()">确定</button>
    <button type="button" onclick="document.getElementById('changePasswordModal').style.display='none'">取消</button>
</div>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs!= null) {
            try {
                rs.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        if (stmt!= null) {
            try {
                stmt.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        if (conn!= null) {
            try {
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
%>
<script>
    function showChangePasswordModal() {
        document.getElementById('changePasswordModal').style.display = 'block';
    }
    function changePassword() {
        var newPassword = document.getElementById('newPassword').value;
        var confirmNewPassword = document.getElementById('confirmNewPassword').value;
        if (newPassword!== confirmNewPassword) {
            alert('新密码和确认密码不一致，请重新输入');
            return;
        }
        var xhr = new XMLHttpRequest();
        xhr.open('POST', 'personal_info1.jsp', true); // 保持与当前文件名一致
        xhr.setRequestHeader('Content-type', 'application/x-www-form-urlencoded');
        xhr.onload = function () {
            if (xhr.status === 200) {
                alert('密码修改成功');
                location.reload();
            } else {
                alert('密码修改失败，请重试');
            }
        };
        var data = "newPassword=" + encodeURIComponent(newPassword);
        xhr.send(data);
        document.getElementById('changePasswordModal').style.display = 'none';
    }
</script>
<%
    // 处理修改密码请求
    if (request.getParameter("newPassword")!= null) {
        String newPassword = request.getParameter("newPassword");
        try {
            String url = "jdbc:mysql://localhost:3306/book_management";
            String user = "root";
            String password = "123456";
            conn = DriverManager.getConnection(url, user, password);
            stmt = conn.createStatement();
            // 注意：此处存在SQL注入风险，实际应用应使用PreparedStatement
            String sql = "UPDATE admin SET password = '" + newPassword + "' WHERE id = 1";
            int rowsAffected = stmt.executeUpdate(sql);
            if (rowsAffected > 0) {
                out.println("<script>alert('密码修改成功');</script>");
                // 重新查询数据库获取最新密码并展示
                sql = "SELECT password FROM admin WHERE id = 1";
                rs = stmt.executeQuery(sql);
                if (rs.next()) {
                    String updatedPassword = rs.getString("password");
%>
<script>
    document.querySelector('p:nth-of-type(2)').textContent = '密码：<%=updatedPassword%>';
</script>
<%
                }
            } else {
                out.println("<script>alert('密码修改失败，请重试');</script>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<script>alert('密码修改失败，请重试');</script>");
        } finally {
            if (stmt!= null) {
                try {
                    stmt.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            if (conn!= null) {
                try {
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }
%>
</body>
</html>