<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>图书分类查询</title>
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
<h1>图书分类查询</h1>

<!-- 搜索表单 -->
<form action="searchCategory" method="get" class="search-form">
    <label>分类名称：</label>
    <input type="text" name="categoryName" value="${param.categoryName}" placeholder="输入分类名称">

    <label>描述关键词：</label>
    <input type="text" name="description" value="${param.description}" placeholder="输入描述关键词">

    <input type="submit" value="搜索">
    <a href="searchCategory" class="reset-link">重置</a>
</form>

<!-- 错误提示 -->
<c:if test="${not empty error}">
    <div class="error-message">${error}</div>
</c:if>

<!-- 结果列表 -->
<c:choose>
    <c:when test="${empty categories}">
        <div style="margin: 20px 0; color: #666;">没有找到匹配的分类信息</div>
    </c:when>
    <c:otherwise>
        <table>
            <tr>
                <th>分类ID</th>
                <th>分类名称</th>
                <th>分类描述</th>
            </tr>
            <c:forEach items="${categories}" var="category">
                <tr>
                    <td>${category.id}</td>
                    <td>${category.categoryName}</td>
                    <td>${category.description}</td>
                </tr>
            </c:forEach>
        </table>
    </c:otherwise>
</c:choose>
</body>
</html>