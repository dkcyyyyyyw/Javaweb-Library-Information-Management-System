package com.example.kechengsheji.servlets;

import javax.servlet.ServletException;
import com.example.kechengsheji.views.Library;
import com.example.kechengsheji.util.DbUtil;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/searchLibraries")
public class LibrarySearchServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String libraryName = request.getParameter("libraryName");
        String location = request.getParameter("location");

        // 移除total_books字段
        String sql = "SELECT id, library_name, location FROM library WHERE 1 = 1";
        List<Object> params = new ArrayList<>();
        if (libraryName != null && !libraryName.isEmpty()) {
            sql += " AND library_name LIKE ?";
            params.add("%" + libraryName + "%");
        }
        if (location != null && !location.isEmpty()) {
            sql += " AND location LIKE ?";
            params.add("%" + location + "%");
        }

        List<Library> libraries = new ArrayList<>();
        try (Connection conn = DbUtil.getCon();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Library library = new Library();
                library.setId(rs.getLong("id"));
                library.setLibraryName(rs.getString("library_name"));
                library.setLocation(rs.getString("location"));
                libraries.add(library);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        request.setAttribute("libraries", libraries);
        // 确保转发到正确的JSP页面
        request.getRequestDispatcher("/userHome.jsp").forward(request, response);
    }
}