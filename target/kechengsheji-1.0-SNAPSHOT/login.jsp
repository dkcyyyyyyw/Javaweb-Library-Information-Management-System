<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>图书信息管理系统 - 登录</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: url("images/background.jpg") no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f0f2f5;
        }

        .login-container {
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
            width: 100%;
            max-width: 400px;
        }

        /* 添加错误提示样式（保持居中） */
        .error-message,
        .alert {
            text-align: center; /* 新增居中样式 */
        }
    </style>
</head>

<body>
<div class="login-container">
    <h2 class="text-center mb-4">图书信息管理系统</h2>
    <p class="text-center text-muted mb-4">请登录您的账户</p>

    <!-- 注册成功提示（Bootstrap默认居中，无需额外设置） -->
    <c:if test="${param.registerSuccess != null}">
        <div class="alert alert-success mt-3">注册成功，请登录</div>
    </c:if>

    <!-- 错误提示：用户名/密码错误 或 数据库异常（新增居中样式） -->
    <c:if test="${not empty error}">
        <div class="error-message">${error}</div>
    </c:if>

    <form action="LoginServlet" method="post" class="needs-validation" novalidate>
        <div class="form-group">
            <label for="username">用户名</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-user"></i></span>
                <input type="text" class="form-control" id="username" name="username"
                       placeholder="请输入注册的用户名" required>
            </div>
        </div>

        <div class="form-group">
            <label for="password">密码</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                <input type="password" class="form-control" id="password" name="password"
                       placeholder="请输入登录密码" required>
            </div>
        </div>

        <button type="submit" class="btn btn-primary mt-4">
            <i class="fas fa-sign-in-alt me-2"></i> 登录
        </button>
    </form>

    <div class="mt-4 text-center">
        <span class="text-muted">还没有账号?</span>
        <a href="register.jsp" class="text-primary text-decoration-none">注册</a>
    </div>

    <!-- 新增忘记密码链接（保持原有位置） -->
    <div class="forgot-password-link text-center"> <!-- 新增text-center类 -->
        忘记密码？<a href="${pageContext.request.contextPath}/forgotPassword.jsp">点击</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (function () {
        'use strict'
        const forms = document.querySelectorAll('.needs-validation')
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', function (event) {
                if (!form.checkValidity()) {
                    event.preventDefault()
                    event.stopPropagation()
                }
                form.classList.add('was-validated')
            }, false)
        })
    })()
</script>
</body>

</html>