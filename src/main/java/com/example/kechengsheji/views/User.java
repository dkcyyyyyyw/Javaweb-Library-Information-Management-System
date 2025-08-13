package com.example.kechengsheji.views;

public class User {
    private int id;
    private String username;
    private String password;
    private String studentId; // 学号
    private String name; // 姓名
    private String gender; // 性别
    private String major; // 专业
    //private String borrowedBooks; // 已借图书列表（原字段）
    //private int borrowedBooksCount; // 新增：已借图书数量

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getMajor() {
        return major;
    }

    public void setMajor(String major) {
        this.major = major;
    }

/*    public String getBorrowedBooks() {
        return borrowedBooks;
    }

    public void setBorrowedBooks(String borrowedBooks) {
        this.borrowedBooks = borrowedBooks;
        // 自动更新已借数量（可选逻辑：根据实际存储格式计算，例如逗号分隔的图书ID列表）
        if (borrowedBooks != null && !borrowedBooks.isEmpty()) {
            this.borrowedBooksCount = borrowedBooks.split(",").length; // 假设以逗号分隔
        } else {
            this.borrowedBooksCount = 0;
        }
    }

    // 新增：已借图书数量的 Getter
    public int getBorrowedBooksCount() {
        return borrowedBooksCount;
    }

    // 新增：已借图书数量的 Setter（如需手动设置）
    public void setBorrowedBooksCount(int borrowedBooksCount) {
        this.borrowedBooksCount = borrowedBooksCount;
    }*/
}