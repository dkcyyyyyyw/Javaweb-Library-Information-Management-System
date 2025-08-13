<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // 从 session 中获取当前登录用户
    String username = (String) session.getAttribute("username");

    // 检查用户是否已登录
    if (username == null || username.isEmpty()) {
        response.sendRedirect("login.jsp"); // 未登录则重定向到登录页面
        return;
    }

    try (
            // 加载数据库驱动
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/book_management?serverTimezone=UTC",
                    "root",
                    "123456"
            );
            // 查询当前用户信息
            PreparedStatement pstmt = conn.prepareStatement("SELECT id, username, studentId, name, gender, major FROM user WHERE username = ?")
    ) {
        pstmt.setString(1, username);
        try (ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                // 将用户信息存储到 pageContext 中供 JSP 使用
                pageContext.setAttribute("id", rs.getInt("id"));
                pageContext.setAttribute("username", rs.getString("username"));
                // 修正字段名，原代码可能存在拼写错误
                pageContext.setAttribute("studentId", rs.getString("studentId"));
                pageContext.setAttribute("name", rs.getString("name"));
                pageContext.setAttribute("gender", rs.getString("gender"));
                pageContext.setAttribute("major", rs.getString("major"));
            } else {
                // 用户不存在，可能是数据库被篡改，登出用户
                session.invalidate();
                response.sendRedirect("login.jsp?error=userNotFound");
                return;
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
        // 发生错误，重定向到错误页面
        response.sendRedirect("error.jsp?message=Database+error");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人信息</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }

        .container {
            background-color: #f9f9f9;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #333;
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        table, th, td {
            border: 1px solid #ddd;
            padding: 10px;
        }

        th {
            background-color: #f2f2f2;
            text-align: left;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }

        button:hover {
            background-color: #45a049;
        }

        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
        }

        .modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 300px;
            border-radius: 8px;
        }

        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }

        .close:hover,
        .close:focus {
            color: black;
            text-decoration: none;
            cursor: pointer;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
        }

        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }

        .btn-group {
            text-align: right;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>个人信息</h2>

    <table>
        <tr>
            <th>ID</th>
            <td>${id}</td>
        </tr>
        <tr>
            <th>用户名</th>
            <td>${username}</td>
        </tr>
        <tr>
            <th>学号</th>
            <td>${studentId}</td>
        </tr>
        <tr>
            <th>姓名</th>
            <td>${name}</td>
        </tr>
        <tr>
            <th>性别</th>
            <td>${gender}</td>
        </tr>
        <tr>
            <th>专业</th>
            <td>${major}</td>
        </tr>
    </table>

    <div>
        <button id="changePasswordBtn">修改密码</button>
        <button id="changeBaseInfoBtn">修改基础信息</button>
    </div>
</div>

<!-- 修改密码弹窗 -->
<div id="changePasswordModal" class="modal">
    <div class="modal-content">
        <span class="close" id="closePasswordModal">&times;</span>
        <h3>修改密码</h3>
        <form id="changePasswordForm">
            <div class="form-group">
                <label for="newPassword">新密码：</label>
                <input type="password" id="newPassword" name="newPassword" required>
            </div>
            <div class="form-group">
                <label for="confirmPassword">确认密码：</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required>
            </div>
            <div class="btn-group">
                <button type="button" id="cancelChangePasswordBtn">取消</button>
                <button type="button" id="confirmChangePasswordBtn">确定</button>
            </div>
        </form>
    </div>
</div>

<!-- 修改基础信息弹窗 -->
<div id="changeBaseInfoModal" class="modal">
    <div class="modal-content">
        <span class="close" id="closeBaseInfoModal">&times;</span>
        <h3>修改基础信息</h3>
        <form id="changeBaseInfoForm">
            <div class="form-group">
                <label for="name">姓名：</label>
                <input type="text" id="name" name="name" value="${name}" required>
            </div>
            <div class="form-group">
                <label for="gender">性别：</label>
                <input type="text" id="gender" name="gender" value="${gender}" required>
            </div>
            <div class="form-group">
                <label for="major">专业：</label>
                <input type="text" id="major" name="major" value="${major}" required>
            </div>
            <div class="btn-group">
                <button type="button" id="cancelChangeBaseInfoBtn">取消</button>
                <button type="button" id="confirmChangeBaseInfoBtn">确定</button>
            </div>
        </form>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    // 修改密码弹窗逻辑
    $(document).ready(function() {
        // 显示修改密码弹窗
        $('#changePasswordBtn').click(function() {
            $('#changePasswordModal').show();
        });

        // 关闭修改密码弹窗
        $('#closePasswordModal, #cancelChangePasswordBtn').click(function() {
            $('#changePasswordModal').hide();
        });

        // 确认修改密码
        $('#confirmChangePasswordBtn').click(function() {
            var newPassword = $('#newPassword').val();
            var confirmPassword = $('#confirmPassword').val();

            if (newPassword === '') {
                alert('新密码不能为空');
                return;
            }

            if (newPassword !== confirmPassword) {
                alert('两次输入的密码不一致');
                return;
            }

            // 发送AJAX请求修改密码
            $.ajax({
                type: 'POST',
                url: 'changePasswordServlet',
                data: {
                    username: '${username}',
                    newPassword: newPassword
                },
                success: function(response) {
                    if (response === 'success') {
                        alert('密码修改成功');
                        $('#changePasswordModal').hide();
                    } else {
                        alert('密码修改失败：' + response);
                    }
                },
                error: function() {
                    alert('服务器错误，请稍后重试');
                }
            });
        });
    });

    // 修改基础信息弹窗逻辑
    $(document).ready(function() {
        // 显示修改基础信息弹窗
        $('#changeBaseInfoBtn').click(function() {
            $('#changeBaseInfoModal').show();
        });

        // 关闭修改基础信息弹窗
        $('#closeBaseInfoModal, #cancelChangeBaseInfoBtn').click(function() {
            $('#changeBaseInfoModal').hide();
        });

        // 确认修改基础信息
        $('#confirmChangeBaseInfoBtn').click(function() {
            var name = $('#name').val();
            var gender = $('#gender').val();
            var major = $('#major').val();

            if (name === '' || gender === '' || major === '') {
                alert('所有字段均为必填项');
                return;
            }

            // 发送AJAX请求修改基础信息
            $.ajax({
                type: 'POST',
                url: 'changeBaseInfoServlet',
                data: {
                    username: '${username}',
                    name: name,
                    gender: gender,
                    major: major
                },
                success: function(response) {
                    if (response === 'success') {
                        alert('基础信息修改成功');
                        // 刷新页面更新显示
                        location.reload();
                    } else {
                        alert('基础信息修改失败：' + response);
                    }
                },
                error: function() {
                    alert('服务器错误，请稍后重试');
                }
            });
        });
    });

    // 点击弹窗外部关闭弹窗
    $(document).click(function(event) {
        if ($(event.target).is('#changePasswordModal')) {
            $('#changePasswordModal').hide();
        }
        if ($(event.target).is('#changeBaseInfoModal')) {
            $('#changeBaseInfoModal').hide();
        }
    });
</script>
</body>
</html>