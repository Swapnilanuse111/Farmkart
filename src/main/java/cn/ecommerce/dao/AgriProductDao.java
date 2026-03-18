package cn.ecommerce.dao;

import cn.ecommerce.connection.DbCon;
import cn.ecommerce.model.AgriProduct;
import java.sql.*;
import java.util.*;

public class AgriProductDao {

    private AgriProduct mapRow(ResultSet rs) throws SQLException {
        AgriProduct p = new AgriProduct();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setCategory(rs.getString("category"));
        p.setPrice(rs.getDouble("price"));
        p.setImage(rs.getString("image"));
        p.setUnits(rs.getString("units"));
        p.setBenefits(rs.getString("benefits"));
        try { p.setSubcategory(rs.getString("subcategory")); } catch (SQLException ignored) {}
        try { p.setGerminationRate(rs.getDouble("germination_rate")); } catch (SQLException ignored) {}
        try { p.setSeedDensity(rs.getDouble("seed_density")); } catch (SQLException ignored) {}
        try { p.setOrganic(rs.getBoolean("organic")); } catch (SQLException ignored) {}
        return p;
    }

    public List<String> getDistinctCategories() {
        List<String> categories = new ArrayList<>();
        String query = "SELECT DISTINCT category FROM agri_products ORDER BY category";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                categories.add(rs.getString("category"));
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return categories;
    }

    public List<AgriProduct> getAllAgriProducts() {
        List<AgriProduct> products = new ArrayList<>();
        String query = "SELECT id, name, category, subcategory, price, image, units, benefits FROM agri_products";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                products.add(mapRow(rs));
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<AgriProduct> getProductsByCategory(String category) {
        List<AgriProduct> products = new ArrayList<>();
        String query = "SELECT id, name, category, subcategory, price, image, units, benefits FROM agri_products WHERE category = ?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, category);
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    products.add(mapRow(rs));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<AgriProduct> getProductsBySubcategory(String subcategory) {
        List<AgriProduct> products = new ArrayList<>();
        String query = "SELECT id, name, category, subcategory, price, image, units, benefits FROM agri_products WHERE subcategory = ?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, subcategory);
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    products.add(mapRow(rs));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<AgriProduct> getProductsByCategories(List<String> categories) {
        List<AgriProduct> products = new ArrayList<>();
        if (categories == null || categories.isEmpty()) return products;
        String placeholders = String.join(",", Collections.nCopies(categories.size(), "?"));
        String query = "SELECT id, name, category, subcategory, price, image, units, benefits FROM agri_products WHERE category IN (" + placeholders + ")";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            for (int i = 0; i < categories.size(); i++) {
                pst.setString(i + 1, categories.get(i));
            }
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    products.add(mapRow(rs));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public AgriProduct getSingleAgriProduct(int id) {
        AgriProduct product = null;
        String query = "SELECT id, name, category, subcategory, price, image, units, benefits FROM agri_products WHERE id = ?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, id);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    product = mapRow(rs);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return product;
    }

    public boolean addAgriProduct(AgriProduct product) {
        String query = "INSERT INTO agri_products (name, category, subcategory, price, image, units, benefits) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, product.getName());
            pst.setString(2, product.getCategory());
            pst.setString(3, product.getSubcategory());
            pst.setDouble(4, product.getPrice());
            pst.setString(5, product.getImage());
            pst.setString(6, product.getUnits());
            pst.setString(7, product.getBenefits());
            return pst.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateAgriProduct(AgriProduct product) {
        String query = "UPDATE agri_products SET name=?, category=?, subcategory=?, price=?, image=?, units=?, benefits=? WHERE id=?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, product.getName());
            pst.setString(2, product.getCategory());
            pst.setString(3, product.getSubcategory());
            pst.setDouble(4, product.getPrice());
            pst.setString(5, product.getImage());
            pst.setString(6, product.getUnits());
            pst.setString(7, product.getBenefits());
            pst.setInt(8, product.getId());
            return pst.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteAgriProduct(int id) {
        String query = "DELETE FROM agri_products WHERE id=?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, id);
            return pst.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }
}