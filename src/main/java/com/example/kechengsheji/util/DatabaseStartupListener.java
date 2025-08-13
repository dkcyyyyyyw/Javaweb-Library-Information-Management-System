package com.example.kechengsheji.util;

import com.example.kechengsheji.util.DbUtil;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.sql.Connection;
import java.sql.SQLException;

@WebListener
public class DatabaseStartupListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            Connection connection = DbUtil.getCon();
            // 这里可以根据需要进行一些额外操作，比如记录连接成功日志等
            System.out.println("项目启动时成功连接数据库，连接对象：" + connection);
        } catch (Exception e) {
            System.err.println("项目启动时连接数据库失败：" + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // 可在项目关闭时添加释放资源等操作，目前可暂不处理
    }
}