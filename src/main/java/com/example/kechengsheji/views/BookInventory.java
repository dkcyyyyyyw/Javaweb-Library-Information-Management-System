package com.example.kechengsheji.views;

// 图书库存量信息
public class BookInventory {
    private Long id;
    private Book book;            // 关联的图书
    private Library library;      // 关联的书库
    private Integer stockQuantity; // 库存数量
    private Integer availableQuantity; // 可用数量（未借出）
    private String shelfLocation; // 书架位置

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Book getBook() { return book; }
    public void setBook(Book book) { this.book = book; }
    public Library getLibrary() { return library; }
    public void setLibrary(Library library) { this.library = library; }
    public Integer getStockQuantity() { return stockQuantity; }
    public void setStockQuantity(Integer stockQuantity) { this.stockQuantity = stockQuantity; }
    public Integer getAvailableQuantity() { return availableQuantity; }
    public void setAvailableQuantity(Integer availableQuantity) { this.availableQuantity = availableQuantity; }
    public String getShelfLocation() { return shelfLocation; }
    public void setShelfLocation(String shelfLocation) { this.shelfLocation = shelfLocation; }
}
