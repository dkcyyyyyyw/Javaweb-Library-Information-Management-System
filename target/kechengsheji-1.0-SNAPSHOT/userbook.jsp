<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>图书查询</title>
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
    </style>
</head>
<body>
<h1>图书查询</h1>

<div class="search-form">
    <form action="searchBooks" method="get">
        <label>书名：</label>
        <input type="text" name="title" value="${param.title}">

        <label>作者：</label>
        <input type="text" name="author" value="${param.author}">

        <input type="submit" value="搜索">
        <a href="searchBooks" class="reset-link">重置</a>
    </form>
</div>

<!-- 错误提示（增强版：显示具体异常信息） -->
<c:if test="${not empty error}">
    <div class="error-message">
        操作失败：${error} <br>
        <small>请检查输入条件或联系管理员</small>
    </div>
</c:if>

<table>
    <tr>
        <th>图书ID</th>
        <th>书名</th>
        <th>作者</th>
        <th>ISBN</th>
        <th>价格</th>
        <th>分类</th>
    </tr>
    <c:if test="${empty books}">
        <tr>
            <td colspan="6" style="text-align: center;">无符合条件的图书记录</td>
        </tr>
    </c:if>
    <c:forEach items="${books}" var="book">
        <tr>
            <td>${book.id}</td>
            <td>${book.title}</td>
            <td>${book.author}</td>
            <td>${book.isbn}</td>
            <td>${book.price}</td>
            <td>${book.category.categoryName}</td>
        </tr>
    </c:forEach>
</table>
</body>
</html>