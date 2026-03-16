package model;

public class Product {
    private int productId;
    private String productName;
    private String description;
    private double price;
    private Double discountPrice; // Dùng Double để có thể nhận null
    private String image;
    private int categoryId;

    public Product() {
    }

    public Product(int productId, String productName, String description, double price, Double discountPrice,
            String image, int categoryId) {
        this.productId = productId;
        this.productName = productName;
        this.description = description;
        this.price = price;
        this.discountPrice = discountPrice;
        this.image = image;
        this.categoryId = categoryId;
    }

    // Getters and Setters
    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public Double getDiscountPrice() {
        return discountPrice;
    }

    public void setDiscountPrice(Double discountPrice) {
        this.discountPrice = discountPrice;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    // Helper method để lấy giá hiện tại (ưu tiên giá giảm)
    public double getCurrentPrice() {
        return (discountPrice != null && discountPrice > 0) ? discountPrice : price;
    }
}
