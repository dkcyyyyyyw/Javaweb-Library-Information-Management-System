package com.example.kechengsheji.views;

import java.util.ArrayList;
import java.util.List;

// 书库信息
public class Library {
    private Long id;
    private String libraryName;   // 书库名称
    private String location;      // 书库位置
    private List<BookInventory> inventories = new ArrayList<>(); // 该仓库的库存信息

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getLibraryName() { return libraryName; }
    public void setLibraryName(String libraryName) { this.libraryName = libraryName; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public List<BookInventory> getInventories() { return inventories; }
    public void setInventories(List<BookInventory> inventories) { this.inventories = inventories; }
}

