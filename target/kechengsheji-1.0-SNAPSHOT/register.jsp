<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>图书信息管理系统 - 注册</title>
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
        // 保持原有JavaScript代码不变
        function showTab(tabName) {
            document.querySelectorAll('.tab-content').forEach(content => {
                content.style.display = 'none';
            });
            document.querySelectorAll('.tab').forEach(tab => {
                tab.classList.remove('active');
            });
            document.getElementById(tabName).style.display = 'block';
            event.currentTarget.classList.add('active');
        }
    </script>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>图书信息管理系统</h1>
    </div>

    <div class="content">
        <div id="register" class="tab-content" style="display: block;">
            <div class="error">${error}</div>
            <form action="RegisterServlet" method="post">
                <!-- 新增学号字段 -->
                <div class="form-group student-id">
                    <label>学号:</label>
                    <input type="text" name="studentId" required placeholder="请输入学号">
                </div>
                <!-- 新增姓名字段 -->
                <div class="form-group name">
                    <label>姓名:</label>
                    <input type="text" name="name" required placeholder="请输入姓名">
                </div>
                <!-- 新增性别字段 -->
                <div class="form-group gender">
                    <label>性别:</label>
                    <select name="gender" required>
                        <option value="">请选择</option>
                        <option value="男">男</option>
                        <option value="女">女</option>
                    </select>
                </div>
                <!-- 新增专业字段 -->
                <div class="form-group major">
                    <label>专业:</label>
                    <input type="text" name="major" required placeholder="请输入专业">
                </div>

                <!-- 原用户名字段 -->
                <div class="form-group">
                    <label>用户名:</label>
                    <input type="text" name="username" required placeholder="请输入用户名">
                </div>
                <!-- 原密码字段 -->
                <div class="form-group">
                    <label>密码:</label>
                    <input type="password" name="password" required placeholder="请输入密码">
                </div>
                <div class="form-group">
                    <label>确认密码:</label>
                    <input type="password" name="confirmPassword" required placeholder="请再次输入密码">
                </div>

                <button type="submit">注册</button>
            </form>
            <div class="login-link">
                已有账号? <a href="login.jsp">登录</a>
            </div>
        </div>
    </div>
<%--</body>--%>
</html>