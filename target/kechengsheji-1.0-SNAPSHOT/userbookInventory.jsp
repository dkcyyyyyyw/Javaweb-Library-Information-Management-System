<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>图书库存查询</title>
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
        .search-form input[type="text"],
        .search-form input[type="date"] {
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
        .promoted {
            color: #f44336;
            font-weight: bold;
        }
    </style>
</head>
<body>
<h1>图书库存查询</h1>

<!-- 搜索表单 -->
<div class="search-form">
    <form action="searchInventory" method="get">
        <label>书名：</label>
        <input type="text" name="title" value="${param.title}">

        <label>书库名称：</label>
        <input type="text" name="libraryName" value="${param.library_Name}">

        <input type="submit" value="搜索">
        <a href="searchInventory" class="reset-link">重置</a>
    </form>
</div>

<!-- 结果列表 -->
<table>
    <tr>
        <th>库存ID</th>
        <th>书名</th>
        <th>书库</th>
        <th>总库存</th>
        <th>可用数量</th>
        <th>书架位置</th>
    </tr>
    <c:forEach items="${inventories}" var="inventory">
        <tr>
            <td>${inventory.id}</td>
            <td>${inventory.book.title}</td>
            <td>${inventory.library.libraryName}</td>
            <td>${inventory.stockQuantity}</td>
            <td>${inventory.availableQuantity}</td>
            <td>${inventory.shelfLocation}</td>
        </tr>
    </c:forEach>
</table>
</body>
</html>