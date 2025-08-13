package com.example.kechengsheji.servlets;

import com.example.kechengsheji.util.DbUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet(name = "RegisterServlet", value = "/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        System.out.println("请求对象: " + request);
        // 获取所有注册信息参数
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String major = request.getParameter("major");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        System.out.println("获取密码参数后，请求对象: " + request);

        System.out.println("[注册请求] 用户名: " + username + ", 密码长度: " + (password != null? password.length() : 0));

        // 基础验证
        if (studentId == null || studentId.isEmpty() ||
                name == null || name.isEmpty() ||
                gender == null || gender.isEmpty() ||
                major == null || major.isEmpty() ||
                username == null || username.isEmpty() ||
                password == null || password.isEmpty() ||
                confirmPassword == null ||!password.equals(confirmPassword)) {
            request.setAttribute("error", "请填写完整信息，且两次密码需一致");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement checkStmt = null;
        PreparedStatement insertStmt = null;
        ResultSet rs = null;

        try {
            conn = DbUtil.getCon();
            System.out.println("数据库连接成功，当前连接对象: " + conn);

            // 检查用户名是否存在
            String checkSql = "SELECT username FROM user WHERE username =?";
            checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, username);
            rs = checkStmt.executeQuery();

            if (rs.next()) {
                request.setAttribute("error", "用户名已被注册，请更换用户名");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            System.out.println("准备插入用户，用户名: " + username + ", 密码: " + password);
            // 修改插入SQL语句，包含所有需要插入的字段
            String insertSql = "INSERT INTO user (studentId, name, gender, major, username, password) VALUES (?,?,?,?,?,?)";
            insertStmt = conn.prepareStatement(insertSql);
            insertStmt.setString(1, studentId);
            insertStmt.setString(2, name);
            insertStmt.setString(3, gender);
            insertStmt.setString(4, major);
            insertStmt.setString(5, username);
            insertStmt.setString(6, password);
            int rowsAffected = insertStmt.executeUpdate();

            System.out.println("【核心日志】插入结果：受影响行数 " + rowsAffected);
            if (rowsAffected != 1) {
                throw new SQLException("插入失败，受影响行数异常");
            }

            response.sendRedirect("login.jsp?registerSuccess=true");

        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("【错误详情】" + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "注册失败: " + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } finally {
            // 关闭资源
            try {
                if (rs != null) rs.close();
                if (checkStmt != null) checkStmt.close();
                if (insertStmt != null) insertStmt.close();
                if (conn != null) DbUtil.close(conn);
            } catch (SQLException e) {
                System.err.println("资源关闭失败: " + e.getMessage());
            }
        }
    }
}