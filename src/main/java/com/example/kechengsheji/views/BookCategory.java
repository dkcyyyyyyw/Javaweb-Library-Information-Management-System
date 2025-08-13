package com.example.kechengsheji.views;

import java.awt.print.Book;
import java.util.ArrayList;
import java.util.List;

// 图书分类信息
public class BookCategory {
    private Long id;
    private String categoryName;
    private String description;
    private List<Book> books = new ArrayList<>();

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public List<Book> getBooks() { return books; }
    public void setBooks(List<Book> books) { this.books = books; }
}
