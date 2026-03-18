package cn.ecommerce.model;

public class Product {
    private int id;
    private String name;
    private String category;
    private double price;               
    private String units;
    private String image;
    private String benefits;
    private String subcategory;

    public Product() {}

    public Product(int id, String name, String category, double price, String units, String image, String benefits) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.price = price;
        this.units = units;
        this.image = image;
        this.benefits = benefits;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getUnits() { return units; }
    public void setUnits(String units) { this.units = units; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public String getBenefits() { return benefits; }
    public void setBenefits(String benefits) { this.benefits = benefits; }

    public String getSubcategory() { return subcategory; }
    public void setSubcategory(String subcategory) { this.subcategory = subcategory; }

    @Override
    public String toString() {
        return "Product [id=" + id + ", name=" + name + ", category=" + category + ", price=" + price + ", units="
                + units + ", image=" + image + ", benefits=" + benefits + "]";
    }
}