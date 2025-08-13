<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <meta charset="UTF-8">
    <title>用户管理</title>
    <style>
        .edit-btn {
            background-color: #428bca;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
        }

        .delete-btn {
            background-color: #d9534f;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
        }

        .form-container {
            margin-top: 20px;
            padding: 15px;
            border: 1px solid #ddd;
            background-color: #f5f5f5;
        }

        body {
            text-align: center;
            padding-top: 20px;
        }

        table {
            margin: 0 auto;
            width: 90%; /* 增加表格宽度 */
            border-collapse: collapse;
        }

        th, td {
            padding: 10px; /* 增加单元格内边距 */
            border: 1px solid #ddd;
        }

        .search-container {
            margin-bottom: 15px;
        }

        .show-all-btn {
            background-color: #5cb85c;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
            margin-left: 5px;
        }
    </style>
</head>

<body>
<h2>用户管理</h2>
<div class="search-container">
    <input type="text" id="searchStudentId" placeholder="搜索学号">
    <input type="text" id="searchName" placeholder="搜索姓名">
    <input type="text" id="searchMajor" placeholder="搜索专业">
    <button type="button" onclick="searchUsers()">搜索</button>
    <button type="button" onclick="showAddUserModal()">添加用户</button>
    <button type="button" class="show-all-btn" onclick="showAllUsers()">显示全部</button>
</div>

<!-- 编辑表单 - 默认隐藏 -->
<div class="form-container" id="editForm" style="display: none;">
    <h3 id="formTitle">编辑用户</h3>
    <form action="adminHome.jsp" method="post">
        <input type="hidden" id="editId" name="id">
        <label>用户名: <input type="text" id="editUsername" name="username" required></label><br>
        <label>密码: <input type="text" id="editPassword" name="password" required></label><br>
        <input type="submit" name="action" value="保存">
        <button type="button" onclick="document.getElementById('editForm').style.display='none'">取消</button>
    </form>
</div>

<!-- 添加用户弹窗 -->
<div id="addUserModal" style="display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); background-color: white; padding: 20px; border: 1px solid #ddd; box-shadow: 0 0 10px rgba(0, 0, 0, 0.3); z-index: 1000;">
    <h3>添加用户</h3>
    <label>用户名: <input type="text" id="addUsername" required></label><br>
    <label>密码: <input type="password" id="addPassword" required></label><br>
    <label>确认密码: <input type="password" id="confirmPassword" required></label><br>
    <label>学号: <input type="text" id="addStudentId" required></label><br>
    <label>姓名: <input type="text" id="addName" required></label><br>
    <label>性别: <input type="text" id="addGender" required></label><br>
    <label>专业: <input type="text" id="addMajor" required></label><br>
    <button type="button" onclick="addUser()">确定</button>
    <button type="button" onclick="document.getElementById('addUserModal').style.display='none'">取消</button>
</div>

<table border="1">
    <tr>
        <th>用户ID</th>
        <th>用户名</th>
        <th>密码</th>
        <th>学号</th>
        <th>姓名</th>
        <th>性别</th>
        <th>专业</th>
        <th>操作</th>
    </tr>
    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/book_management", "root", "123456");
            stmt = conn.createStatement();

            // 处理删除请求
            String action = request.getParameter("action");
            if ("delete".equals(action)) {
                String id = request.getParameter("id");
                if (id!= null) {
                    stmt.executeUpdate("DELETE FROM user WHERE id=" + id);
                }
                // 重定向回当前页面
                response.sendRedirect("adminHome.jsp?section=userManagement");
            }

            // 处理编辑请求
            if ("保存".equals(action)) {
                String id = request.getParameter("id");
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                if (id!= null && username!= null && password!= null) {
                    stmt.executeUpdate("UPDATE user SET username='" + username + "', password='" + password + "' WHERE id=" + id);
                }
                // 重定向回当前页面
                response.sendRedirect("adminHome.jsp?section=userManagement");
            }

            // 处理添加用户请求
            if ("addUser".equals(action)) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String studentId = request.getParameter("studentId");
                String name = request.getParameter("name");
                String gender = request.getParameter("gender");
                String major = request.getParameter("major");
                if (username!= null && password!= null && studentId!= null && name!= null && gender!= null && major!= null) {
                    String sql = "INSERT INTO user (username, password, studentId, name, gender, major) " +
                            "VALUES ('" + username + "', '" + password + "', '" + studentId + "', '" + name + "', '" + gender + "', '" + major + "')";
                    stmt.executeUpdate(sql);
                }
            }

            // 处理搜索请求
            if ("search".equals(action)) {
                String searchStudentId = request.getParameter("searchStudentId");
                String searchName = request.getParameter("searchName");
                String searchMajor = request.getParameter("searchMajor");
                StringBuilder sql = new StringBuilder("SELECT id, username, password, studentId, name, gender, major FROM user WHERE 1 = 1");
                if (searchStudentId!= null &&!searchStudentId.isEmpty()) {
                    sql.append(" AND studentId = '").append(searchStudentId).append("'");
                }
                if (searchName!= null &&!searchName.isEmpty()) {
                    sql.append(" AND name LIKE '%").append(searchName).append("%'");
                }
                if (searchMajor!= null &&!searchMajor.isEmpty()) {
                    sql.append(" AND major LIKE '%").append(searchMajor).append("%'");
                }
                rs = stmt.executeQuery(sql.toString());
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String username = rs.getString("username");
                    String password = rs.getString("password");
                    String studentId = rs.getString("studentId");
                    String name = rs.getString("name");
                    String gender = rs.getString("gender");
                    String major = rs.getString("major");
    %>
    <tr>
        <td><%=id%></td>
        <td><%=username%></td>
        <td><%=password%></td>
        <td><%=studentId%></td>
        <td><%=name%></td>
        <td><%=gender%></td>
        <td><%=major%></td>
        <td>
            <button class="edit-btn" onclick="editUser(<%=id%>, '<%=username%>', '<%=password%>', '<%=studentId%>', '<%=name%>', '<%=gender%>', '<%=major%>')">编辑</button>
            <button class="delete-btn" onclick="if(confirm('确定要删除这个用户吗？')) window.location='adminHome.jsp?action=delete&id=<%=id%>'">删除</button>
        </td>
    </tr>
    <%
        }
    } else {
        // 查询并显示用户列表（默认情况，无搜索时）
        rs = stmt.executeQuery("SELECT id, username, password, studentId, name, gender, major FROM user");
        while (rs.next()) {
            int id = rs.getInt("id");
            String username = rs.getString("username");
            String password = rs.getString("password");
            String studentId = rs.getString("studentId");
            String name = rs.getString("name");
            String gender = rs.getString("gender");
            String major = rs.getString("major");
    %>
    <tr>
        <td><%=id%></td>
        <td><%=username%></td>
        <td><%=password%></td>
        <td><%=studentId%></td>
        <td><%=name%></td>
        <td><%=gender%></td>
        <td><%=major%></td>
        <td>
            <button class="edit-btn" onclick="editUser(<%=id%>, '<%=username%>', '<%=password%>', '<%=studentId%>', '<%=name%>', '<%=gender%>', '<%=major%>')">编辑</button>
            <button class="delete-btn" onclick="if(confirm('确定要删除这个用户吗？')) window.location='adminHome.jsp?action=delete&id=<%=id%>'">删除</button>
        </td>
    </tr>
    <%
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs!= null) rs.close();
                if (stmt!= null) stmt.close();
                if (conn!= null) conn.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    %>
</table>

<script>
    function editUser(id, username, password, studentId, name, gender, major) {
        document.getElementById('editId').value = id;
        document.getElementById('editUsername').value = username;
        document.getElementById('editPassword').value = password;
        // 可以添加更多字段的赋值逻辑，这里假设编辑表单中无其他字段对应
        document.getElementById('editForm').style.display = 'block';
    }

    function searchUsers() {
        var searchStudentId = document.getElementById('searchStudentId').value;
        var searchName = document.getElementById('searchName').value;
        var searchMajor = document.getElementById('searchMajor').value;
        var url = 'adminHome.jsp?action=search';
        if (searchStudentId) {
            url += '&searchStudentId=' + searchStudentId;
        }
        if (searchName) {
            url += (url.indexOf('?') > -1? '&' : '?') +'searchName=' + searchName;
        }
        if (searchMajor) {
            url += (url.indexOf('?') > -1? '&' : '?') +'searchMajor=' + searchMajor;
        }
        window.location.href = url;
    }

    function showAllUsers() {
        // 清空搜索框
        document.getElementById('searchStudentId').value = '';
        document.getElementById('searchName').value = '';
        document.getElementById('searchMajor').value = '';
        // 重定向到无搜索参数的页面
        window.location.href = 'adminHome.jsp';
    }

    function showAddUserModal() {
        document.getElementById('addUserModal').style.display = 'block';
    }

    function addUser() {
        var username = document.getElementById('addUsername').value;
        var password = document.getElementById('addPassword').value;
        var confirmPassword = document.getElementById('confirmPassword').value;
        var studentId = document.getElementById('addStudentId').value;
        var name = document.getElementById('addName').value;
        var gender = document.getElementById('addGender').value;
        var major = document.getElementById('addMajor').value;

        if (password!== confirmPassword) {
            alert('密码和确认密码不一致，请重新输入');
            return;
        }

        // 发送AJAX请求添加用户到数据库（这里使用原生JavaScript的XMLHttpRequest，也可使用jQuery等库简化操作）
        var xhr = new XMLHttpRequest();
        xhr.open('POST', 'adminHome.jsp?action=addUser', true);
        xhr.setRequestHeader('Content-type', 'application/x-www-form-urlencoded');
        xhr.onload = function () {
            if (xhr.status === 200) {
                // 添加成功，刷新页面显示新用户
                location.reload();
            } else {
                alert('添加用户失败，请重试');
            }
        };
        var data = "username=" + encodeURIComponent(username) + "&password=" + encodeURIComponent(password) +
            "&studentId=" + encodeURIComponent(studentId) + "&name=" + encodeURIComponent(name) +
            "&gender=" + encodeURIComponent(gender) + "&major=" + encodeURIComponent(major);
        xhr.send(data);

        // 隐藏弹窗
        document.getElementById('addUserModal').style.display = 'none';
    }
</script>
</body>

</html>