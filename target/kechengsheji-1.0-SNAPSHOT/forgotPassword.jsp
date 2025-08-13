<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>找回密码</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f9; margin: 0; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        .header { background-color: #333; color: white; padding: 15px 20px; margin-bottom: 20px; border-radius: 5px; }
        .header h1 { margin: 0; }
        .tab-container { display: flex; margin-bottom: 20px; }
        .tab { padding: 10px 20px; background-color: #ddd; cursor: pointer; margin-right: 5px; border-radius: 5px 5px 0 0; }
        .tab.active { background-color: white; font-weight: bold; }
        .content { background-color: white; padding: 20px; border-radius: 0 5px 5px 5px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .error { color: red; margin-bottom: 10px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; }
        .form-group input, .form-group select {
            width: 95%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        button:hover { background-color: #45a049; }
        .login-link { margin-top: 15px; text-align: center; }
        .login-link a { color: #0066cc; text-decoration: none; }
        .login-link a:hover { text-decoration: underline; }
    </style>
    <script>
        function validateForm() {
            var username = document.getElementById("username").value;
            var newPassword = document.getElementById("newPassword").value;
            var confirmPassword = document.getElementById("confirmPassword").value;

            if (username === "") {
                document.getElementById("errorMessage").innerHTML = "用户名不能为空";
                return false;
            }

            if (newPassword === "") {
                document.getElementById("errorMessage").innerHTML = "新密码不能为空";
                return false;
            }

            if (newPassword.length < 6) {
                document.getElementById("errorMessage").innerHTML = "新密码长度至少为6位";
                return false;
            }

            if (newPassword !== confirmPassword) {
                document.getElementById("errorMessage").innerHTML = "两次输入的密码不一致";
                return false;
            }

            return true;
        }

        function resetForm() {
            document.getElementById("username").value = "";
            document.getElementById("newPassword").value = "";
            document.getElementById("confirmPassword").value = "";
            document.getElementById("errorMessage").innerHTML = "";
        }
    </script>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>找回密码</h1>
    </div>

    <div class="content">
        <div class="error" id="errorMessage"></div>

        <form action="<%= request.getContextPath() %>/updatePassword.jsp" method="post" onsubmit="return validateForm()">
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" placeholder="请输入用户名">
            </div>
            <div class="form-group">
                <label for="newPassword">新密码：</label>
                <input type="password" id="newPassword" name="newPassword" placeholder="请输入新密码">
            </div>

            <div class="form-group">
                <label for="confirmPassword">确认密码：</label>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="请再次输入新密码">
            </div>

            <div class="form-group">
                <button type="submit">确定</button>
                <button type="button" onclick="window.location.href='login.jsp'">取消</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>