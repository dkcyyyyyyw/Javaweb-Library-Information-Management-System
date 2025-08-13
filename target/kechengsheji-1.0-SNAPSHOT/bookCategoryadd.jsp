<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>新增图书分类</title>
</head>
<body>
<h1>新增图书分类</h1>
<form action="bookCategorysave.jsp" method="post">
    <table>
        <tr>
            <td>分类名称：</td>
            <td><input type="text" name="categoryName" required></td>
        </tr>
        <tr>
            <td>描述：</td>
            <td><textarea name="description"></textarea></td>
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