<%@ page import="com.example.kechengsheji.Dao.BorrowRecordDAO" %>
<%@ page import="com.example.kechengsheji.util.DbUtil" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%--使用了 Spring 的 Bean 管理--%>
<%@ page import="org.springframework.web.context.WebApplicationContext" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>
<%@ page import="com.example.kechengsheji.Dao.BorrowRecordDAO" %>
<%@ page import="javax.servlet.ServletContext" %>
<%
    ServletContext servletContext = application;
    WebApplicationContext ctx = WebApplicationContextUtils.getWebApplicationContext(servletContext);
    BorrowRecordDAO borrowRecordDAO = ctx.getBean(BorrowRecordDAO.class);
%>
<html>
<head>
    <title>我的借阅记录</title>
    <style>
        table {
            border-collapse: collapse;
            width: 60%;
            margin: 20px auto;
        }
        table, th, td {
            border: 1px solid black;
            text-align: center;
        }
        th, td {
            padding: 8px;
        }
        .title-container {
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<%
    // 从session获取用户名（假设登录时已存储）
    String username = (String) session.getAttribute("username");
    Integer studentId = null;

    if (username != null) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rsUser = null;

        try {
            DbUtil dbUtil = new DbUtil();
            conn = dbUtil.getCon();

            // 查询user表获取用户ID（根据实际表结构调整）
            String sql = "SELECT id FROM user WHERE username = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            rsUser = pstmt.executeQuery();

            if (rsUser.next()) {
                studentId = rsUser.getInt("id");
            } else {
                out.println("<div class='title-container' style='color:red;'>用户信息不存在，请重新登录</div>");
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<div class='title-container' style='color:red;'>数据库错误：" + e.getMessage() + "</div>");
            return;
        } finally {
            try { if (rsUser != null) rsUser.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    } else {
        // 用户未登录，重定向到登录页（需根据实际项目修改登录页路径）
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // 获取借阅记录
    //BorrowRecordDAO borrowRecordDAO = new BorrowRecordDAO(new DbUtil());
    int unreturnedBookCount = 0;
    ResultSet rs = null;
    List<Map<String, Object>> borrowRecordList = new ArrayList<>();

    try {
        unreturnedBookCount = borrowRecordDAO.getUnreturnedBookCount(studentId);
        rs = borrowRecordDAO.getBorrowRecords(studentId);

        while (rs.next()) {
            Map<String, Object> record = new HashMap<>();
            record.put("book_id", rs.getString("book_id"));
            record.put("title", rs.getString("title"));
            record.put("borrow_date", rs.getString("borrow_date"));
            record.put("return_date", rs.getString("return_date"));
            borrowRecordList.add(record);
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<div class='title-container' style='color:red;'>获取借阅记录失败：" + e.getMessage() + "</div>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) { e.printStackTrace(); }
    }

    request.setAttribute("unreturnedBookCount", unreturnedBookCount);
    request.setAttribute("borrowRecordList", borrowRecordList);
%>

<div class="title-container">
    <c:if test="${not empty borrowRecordList}">
        <div>您已借了${unreturnedBookCount}本书</div>
    </c:if>
</div>

<c:if test="${not empty borrowRecordList}">
    <table>
        <thead>
        <tr>
            <th>书号</th>
            <th>书名</th>
            <th>状态</th>
            <th>时间</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="record" items="${borrowRecordList}">
            <tr>
                <td>${record.book_id}</td>
                <td>${record.title}</td>
                <td>
                    <c:choose>
                        <c:when test="${record.return_date == null}">借书</c:when>
                        <c:otherwise>还书</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${record.return_date == null}">${record.borrow_date}</c:when>
                        <c:otherwise>${record.return_date}</c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>

<c:if test="${empty borrowRecordList}">
    <div class="title-container">您当前没有借阅记录</div>
</c:if>
</body>
</html>