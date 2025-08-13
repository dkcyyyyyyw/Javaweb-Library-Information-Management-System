package com.example.kechengsheji.servlets;

import com.example.kechengsheji.util.DbUtil;
import com.example.kechengsheji.views.Book;
import com.example.kechengsheji.views.BookInventory;
import com.example.kechengsheji.views.Library;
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
import java.util.ArrayList;
import java.util.List;

@WebServlet("/searchInventory")
public class BookInventorySearchServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String title = request.getParameter("title");
        String libraryName = request.getParameter("libraryName");

        String sql = "SELECT bi.id, b.title, l.library_name, bi.stock_quantity, bi.available_quantity, bi.shelf_location " +
                "FROM book_inventory bi " +
                "JOIN book b ON bi.book_id = b.id " +
                "JOIN library l ON bi.library_id = l.id " +
                "WHERE 1 = 1";
        List<Object> params = new ArrayList<>();
        if (title != null &&!title.isEmpty()) {
            sql += " AND b.title LIKE ?";
            params.add("%" + title + "%");
        }
        if (libraryName != null &&!libraryName.isEmpty()) {
            sql += " AND l.library_name LIKE ?";
            params.add("%" + libraryName + "%");
        }

        List<BookInventory> inventories = new ArrayList<>();
        try (Connection conn = DbUtil.getCon();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                BookInventory inventory = new BookInventory();
                inventory.setId(rs.getLong("id"));

                // 使用正确的自定义Book类
                Book book = new Book();
                book.setTitle(rs.getString("title"));
                inventory.setBook(book);

                Library library = new Library();
                library.setLibraryName(rs.getString("library_name"));
                inventory.setLibrary(library);

                inventory.setStockQuantity(rs.getInt("stock_quantity"));
                inventory.setAvailableQuantity(rs.getInt("available_quantity"));
                inventory.setShelfLocation(rs.getString("shelf_location"));

                inventories.add(inventory);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        request.setAttribute("inventories", inventories);
        request.getRequestDispatcher("/userHome.jsp").forward(request, response);
    }
}