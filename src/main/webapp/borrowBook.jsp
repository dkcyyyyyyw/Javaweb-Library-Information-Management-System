<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    String bookId = request.getParameter("bookId");
    String result = "error";
    if (bookId != null && !bookId.isEmpty()) {
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            // 数据库连接信息
            String driver = "com.mysql.cj.jdbc.Driver";
            String url = "jdbc:mysql://localhost:3306/book_management?useSSL=false&serverTimezone=Asia/Shanghai";
            String username = "root";
            String password = "123456";

            Class.forName(driver);
            conn = DriverManager.getConnection(url, username, password);
            stmt = conn.createStatement();

            // 1. 查询库存并扣减
            rs = stmt.executeQuery(
                "SELECT available_quantity FROM book_inventory WHERE book_id = " + bookId
            );
            if (rs.next()) {
                int availableQuantity = rs.getInt("available_quantity");
                if (availableQuantity < 1) {
                    result = "书籍无库存，不可借阅";
                    out.print(result);
                    return; // 提前返回，避免无效操作
                }

                // 2. 扣减库存
                int updateRows = stmt.executeUpdate(
                    "UPDATE book_inventory SET available_quantity = available_quantity - 1 WHERE book_id = " + bookId
                );
                if (updateRows <= 0) {
                    result = "库存更新失败";
                    out.print(result);
                    return;
                }

                // 3. 插入借阅记录（需替换 studentId 为实际从 Session 中获取的值）
                String studentId = "1"; // 示例：硬编码，实际需从 session 中获取
                String currentTime = new java.sql.Timestamp(System.currentTimeMillis()).toString();
                int insertRows = stmt.executeUpdate(
                    "INSERT INTO borrow_records (student_id, book_id, borrow_date) " +
                    "VALUES (" + studentId + ", " + bookId + ", '" + currentTime + "')"
                );
                if (insertRows > 0) {
                    result = "success";
                } else {
                    result = "借阅记录插入失败";
                }
            } else {
                result = "书籍库存记录不存在";
            }
        } catch (Exception e) {
            result = e.getMessage();
        } finally {
            // 关闭资源
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
    out.print(result);
%>