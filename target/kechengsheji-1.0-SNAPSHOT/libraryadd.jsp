<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>新增书库</title>
</head>
<body>
<h1>新增书库</h1>
<form action="librarysave.jsp" method="post">
    <table>
        <tr>
            <td>书库名称：</td>
            <td><input type="text" name="libraryName" required></td>
        </tr>
        <tr>
            <td>位置：</td>
            <td><input type="text" name="location" required></td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="保存">
                <input type="button" value="返回" onclick="history.back()">
            </td>
        </tr>
    </table>
</form>
</body>
</html>