package com.example.kechengsheji.views;

import java.time.LocalDate;

// 新书信息（继承自图书基础信息）
public class NewBook {
    private Book book;            // 关联的图书
    private LocalDate publishDate; // 出版日期
    private LocalDate arrivalDate; // 到货日期
    private String publisher;     // 出版社
    private Boolean isPromoted;   // 是否促销

    // Getters and Setters
    public Book getBook() { return book; }
    public void setBook(Book book) { this.book = book; }
    public LocalDate getPublishDate() { return publishDate; }
    public void setPublishDate(LocalDate publishDate) { this.publishDate = publishDate; }
    public LocalDate getArrivalDate() { return arrivalDate; }
    public void setArrivalDate(LocalDate arrivalDate) { this.arrivalDate = arrivalDate; }
    public String getPublisher() { return publisher; }
    public void setPublisher(String publisher) { this.publisher = publisher; }
    public Boolean getIsPromoted() { return isPromoted; }
    public void setIsPromoted(Boolean promoted) { isPromoted = promoted; }
}
