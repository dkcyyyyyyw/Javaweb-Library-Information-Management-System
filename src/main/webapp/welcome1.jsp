<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <meta charset="UTF-8">
    <title>欢迎页面</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            flex-direction: column; /* 改为垂直排列子元素 */
            justify-content: center; /* 水平居中 */
            align-items: center; /* 垂直居中 */
            min-height: 100vh; /* 确保占据整个视口高度 */
            margin: 0;
            padding: 0;
        }

        .welcome-message {
            color: black;
            font-size: 52px;
            text-align: center; /* 添加文本居中样式 */
        }

        .system-message {
            color: black;
            font-size: 32px;
            text-align: center; /* 添加文本居中样式 */
        }

        .thanks-message {
            color: #999; /* 浅灰色 */
            font-size: 25px;
            text-align: center; /* 添加文本居中样式 */
        }
    </style>
</head>

<body>
<p class="welcome-message">欢迎您admin登录管理员界面！</p>
<p class="system-message">欢迎来到图书管理系统！</p>
<p class="thanks-message">感谢您的光临，我们很高兴为您提供服务。</p>
</body>

</html>