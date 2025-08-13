<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="java.time.ZoneId, java.time.ZonedDateTime, java.time.format.DateTimeFormatter" %>
<% request.setAttribute("systemZoneId", ZoneId.systemDefault()); %>
<!DOCTYPE html>
<html>
<head>
    <title>新书查询</title>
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
<h1>新书查询</h1>

<!-- 错误提示区域 -->
<c:if test="${not empty error}">
    <div class="error-message">${error}</div>
</c:if>

<!-- 搜索表单 -->
<div class="search-form">
    <form action="searchNewBooks" method="get">
        <label>书名：</label>
        <input type="text" name="title" value="${param.title}">

        <label>出版日期范围：</label>
        <input type="date" name="startDate" value="${param.startDate}">
        至
        <input type="date" name="endDate" value="${param.endDate}">

        <input type="submit" value="搜索">
        <a href="searchNewBooks" class="reset-link">重置</a>
    </form>
</div>

<!-- 结果列表 -->
<table>
    <tr>
        <th>图书ID</th>
        <th>书名</th>
        <th>作者</th>
        <th>出版日期</th>
        <th>到货日期</th>
        <th>出版社</th>
        <th>促销状态</th>
    </tr>
    <c:if test="${empty newBooks}">
        <tr>
            <td colspan="7" style="text-align: center; font-style: italic;">无符合条件的新书记录</td>
        </tr>
    </c:if>
    <c:forEach items="${newBooks}" var="newBook">
        <tr>
            <td>${newBook.book.id}</td>
            <td>${newBook.book.title}</td>
            <td>${newBook.book.author}</td>
            <td>
                <c:set var="publishDateFormatted" value="${newBook.publishDate.atStartOfDay(systemZoneId).format(DateTimeFormatter.ofPattern('yyyy-MM-dd'))}" />
                    ${publishDateFormatted}
            </td>
            <td>
                <c:set var="arrivalDateFormatted" value="${newBook.arrivalDate.atStartOfDay(systemZoneId).format(DateTimeFormatter.ofPattern('yyyy-MM-dd'))}" />
                    ${arrivalDateFormatted}
            </td>
            <td>${newBook.publisher}</td>
            <td>
                <span class="${newBook.isPromoted ? 'promoted' : ''}">
                        ${newBook.isPromoted ? '促销中' : '正常'}
                </span>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>