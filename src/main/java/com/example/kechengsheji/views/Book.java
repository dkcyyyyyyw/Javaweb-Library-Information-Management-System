package com.example.kechengsheji.views;

import java.util.ArrayList;
import java.util.List;

// 图书基础信息
public class Book {
    private Long id;
    private String title;         // 书名
    private String author;        // 作者
    private String isbn;          // ISBN号
    private Double price;         // 价格
    private BookCategory category; // 所属分类
    private List<BookInventory> inventories = new ArrayList<>(); // 库存信息列表
    private NewBook newBook;      // 新书信息（可为空）

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }
    public BookCategory getCategory() { return category; }
    public void setCategory(BookCategory category) { this.category = category; }
    public List<BookInventory> getInventories() { return inventories; }
    public void setInventories(List<BookInventory> inventories) { this.inventories = inventories; }
    public NewBook getNewBook() { return newBook; }
    public void setNewBook(NewBook newBook) { this.newBook = newBook; }
}
