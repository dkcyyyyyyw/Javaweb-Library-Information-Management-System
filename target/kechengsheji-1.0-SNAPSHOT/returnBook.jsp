<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    String bookId = request.getParameter("bookId");
    String result = "error";
    if (bookId != null && !bookId.isEmpty()) {
        Connection conn = null;
        Statement stmt = null;
        try {
            // 数据库连接信息
            String driver = "com.mysql.cj.jdbc.Driver";
            String url = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
            String username = "root";
            String password = "123456";

            Class.forName(driver);
            conn = DriverManager.getConnection(url, username, password);
            stmt = conn.createStatement();

            // 1. 增加库存
            int updateStockRows = stmt.executeUpdate(
                "UPDATE book_inventory SET available_quantity = available_quantity + 1 WHERE book_id = " + bookId
            );
            if (updateStockRows <= 0) {
                result = "库存更新失败（可能书籍ID不存在）";
                out.print(result);
                return;
            }

            // 2. 更新借阅记录的还书时间（需替换 studentId 为实际从 Session 中获取的值）
            String studentId = "1"; // 示例：硬编码，实际需从 session 中获取
            String currentTime = new java.sql.Timestamp(System.currentTimeMillis()).toString();
            int updateRecordRows = stmt.executeUpdate(
                "UPDATE borrow_records " +
                "SET return_date = '" + currentTime + "' " +
                "WHERE student_id = " + studentId + " AND book_id = " + bookId + " AND return_date IS NULL"
            );
            if (updateRecordRows > 0) {
                result = "success";
            } else {
                result = "还书记录更新失败（无对应未归还的借阅记录）";
            }
        } catch (Exception e) {
            result = e.getMessage();
        } finally {
            // 关闭资源
            try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
    out.print(result);
%>