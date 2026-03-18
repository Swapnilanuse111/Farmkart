package cn.ecommerce.model;

public class AgriProduct extends Product {
    private String subcategory;       // already in Product? If not, keep here.
    private Double germinationRate;    // optional
    private Double seedDensity;        // optional
    private Boolean organic;           // optional

    public AgriProduct() {
        super();
    }

    // Getters and setters for agri-specific fields
    public String getSubcategory() {
        return subcategory;
    }

    public void setSubcategory(String subcategory) {
        this.subcategory = subcategory;
    }

    public Double getGerminationRate() {
        return germinationRate;
    }

    public void setGerminationRate(Double germinationRate) {
        this.germinationRate = germinationRate;
    }

    public Double getSeedDensity() {
        return seedDensity;
    }

    public void setSeedDensity(Double seedDensity) {
        this.seedDensity = seedDensity;
    }

    public Boolean getOrganic() {
        return organic;
    }

    public void setOrganic(Boolean organic) {
        this.organic = organic;
    }
}