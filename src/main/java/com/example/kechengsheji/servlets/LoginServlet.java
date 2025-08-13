package com.example.kechengsheji.servlets;

import com.example.kechengsheji.util.DbUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Logger;

@WebServlet(name = "LoginServlet", value = "/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final Logger logger = Logger.getLogger(LoginServlet.class.getName());

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");

        // 保持从请求中获取 username 和 password（与注册页面一致）
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // 输出调试信息（保持原有日志逻辑）
        System.out.println("请求对象: " + request);
        System.out.println("获取到的用户名: " + username);
        System.out.println("获取到的密码: " + password);

        Connection connection = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            connection = DbUtil.getCon();
            if (connection == null || connection.isClosed()) {
                System.err.println("登录时数据库连接无效");
                request.setAttribute("error", "登录失败: 数据库连接异常");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            // 管理员账号校验（固定逻辑，与注册字段无关）
            if ("admin".equals(username) && "123456".equals(password)) {
                HttpSession session = request.getSession();
                session.setAttribute("user", username);
                session.setAttribute("userId", 1); // 管理员ID固定为1
                session.setAttribute("username", username);
                response.sendRedirect("adminHome.jsp");
                return;
            }

            // 普通用户数据库查询（使用注册的 username 和 password）
            String sql = "SELECT * FROM user WHERE username = ? AND password = ?";
            stmt = connection.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);
            rs = stmt.executeQuery();

            if (rs.next()) {
                logger.info("查询到匹配的用户记录，用户名: " + username);
                HttpSession session = request.getSession();
                session.setAttribute("user", username);
                session.setAttribute("userId", rs.getInt("id")); // 从数据库获取用户ID
                session.setAttribute("username", username); // 存储用户名到Session
                response.sendRedirect("userHome.jsp");
                return;
            } else {
                logger.info("未查询到匹配的用户记录，用户名: " + username);
                request.setAttribute("error", "用户名或密码错误");
            }

            request.getRequestDispatcher("login.jsp").forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "登录失败: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } finally {
            // 资源关闭逻辑保持不变
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (connection != null) DbUtil.close(connection);
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}