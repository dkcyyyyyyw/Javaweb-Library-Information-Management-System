package com.example.kechengsheji.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import org.springframework.stereotype.Component;

/*@Component 注解：将 DbUtil 类标记为 Spring
        的组件 Bean，Spring 会自动将其注册到容器中。*/
@Component
public class DbUtil {
    private static final Logger logger = Logger.getLogger(DbUtil.class.getName());
    private static final String TAG = "DbUtil";

    // 数据库连接参数
    private static final String DRIVER_CLASS = "com.mysql.cj.jdbc.Driver";
    private static final String DB_NAME = "book_management";
    private static final String USER = "root";
    private static final String PASSWORD = "123456";
    private static final String IP = "localhost";
    private static final int PORT = 3306;

    // 数据库连接参数配置
    private static final boolean USE_SSL = false;
    private static final String SERVER_TIMEZONE = "UTC";
    private static final boolean ALLOW_PUBLIC_KEY_RETRIEVAL = true;
    private static final String CHARACTER_ENCODING = "utf8";

    // 获取数据库连接
    public static Connection getCon() throws ClassNotFoundException, SQLException {
        logger.info("开始获取数据库连接...");

        // 加载数据库驱动
        Class.forName(DRIVER_CLASS);
        logger.info("数据库驱动加载成功: " + DRIVER_CLASS);

        // 构建数据库连接URL（修正参数分隔符为 &）
        String url = buildConnectionUrl();
        System.out.println("构建的数据库连接URL为: " + url);
        logger.info("数据库连接URL: " + url);

        // 获取数据库连接
        Connection connection = DriverManager.getConnection(url, USER, PASSWORD);
        logger.info("数据库连接成功");

        return connection;
    }

    // 构建数据库连接URL（带参数）
    public static String buildConnectionUrl() {
        StringBuilder urlBuilder = new StringBuilder();
        urlBuilder.append("jdbc:mysql://")
                .append(IP)
                .append(":")
                .append(PORT)
                .append("/")
                .append(DB_NAME)
                .append("?");

        // 使用 & 作为参数分隔符（不要使用 &amp; 或 ;）
        urlBuilder.append("useSSL=").append(USE_SSL).append("&");
        urlBuilder.append("serverTimezone=").append(SERVER_TIMEZONE).append("&");
        urlBuilder.append("allowPublicKeyRetrieval=").append(ALLOW_PUBLIC_KEY_RETRIEVAL).append("&");
        urlBuilder.append("characterEncoding=").append(CHARACTER_ENCODING);

        return urlBuilder.toString();
    }

    // 关闭数据库连接
    public static void close(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                logger.info("数据库连接已关闭");
            } catch (SQLException e) {
                logger.log(Level.SEVERE, "关闭数据库连接失败", e);
                throw new RuntimeException("关闭数据库连接失败", e);
            }
        }
    }

    // 新增获取用户名方法
    public static String getUsername() {
        return USER;
    }

    // 新增获取密码方法
    public static String getPassword() {
        return PASSWORD;
    }
}