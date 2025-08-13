package com.example.kechengsheji.Dao;

import com.example.kechengsheji.util.DbUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/*@Repository 注解：将 BorrowRecordDAO 类标记为 Spring
        的仓库 Bean，Spring 会自动将其注册到容器中。*/
@Repository
public class BorrowRecordDAO {
    /*@Autowired 注解：用于自动注入 DbUtil 类型的 Bean，
    Spring 会在容器中查找匹配的 Bean 并将其注入到 dbUtil 字段中。*/
    @Autowired
    private DbUtil dbUtil;

    // 获取用户未归还的书籍数量
    public int getUnreturnedBookCount(int studentId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM borrow_records WHERE student_id =? AND return_date IS NULL";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DbUtil.getCon();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, studentId);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) dbUtil.close(conn);
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return count;
    }

    // 获取用户的借阅记录
    public ResultSet getBorrowRecords(int studentId) {
        String sql = "SELECT br.record_id, b.id AS book_id, b.title, br.borrow_date, br.return_date " +
                "FROM borrow_records br " +
                "JOIN book b ON br.book_id = b.id " +
                "WHERE br.student_id =?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = dbUtil.getCon();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, studentId);
            rs = pstmt.executeQuery();
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return rs;
    }
}