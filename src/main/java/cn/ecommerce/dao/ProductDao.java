package cn.ecommerce.dao;

import cn.ecommerce.connection.DbCon;
import cn.ecommerce.model.Cart;
import cn.ecommerce.model.Product;
import java.sql.*;
import java.util.*;

public class ProductDao {

    // No connection field – each method gets its own connection.

    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        String query = "SELECT id, name, category, price, image, units, benefits FROM products";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setCategory(rs.getString("category"));
                p.setPrice(rs.getDouble("price"));
                p.setUnits(rs.getString("units"));
                p.setImage(rs.getString("image"));
                p.setBenefits(rs.getString("benefits"));
                products.add(p);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<Cart> getCartProducts(ArrayList<Cart> cartList) {
        List<Cart> products = new ArrayList<>();
        if (cartList == null || cartList.isEmpty()) return products;
        String query = "SELECT id, name, category, price FROM products WHERE id=?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            for (Cart item : cartList) {
                pst.setInt(1, item.getId());
                try (ResultSet rs = pst.executeQuery()) {
                    if (rs.next()) {
                        Cart row = new Cart();
                        row.setId(rs.getInt("id"));
                        row.setName(rs.getString("name"));
                        row.setCategory(rs.getString("category"));
                        row.setPrice(rs.getDouble("price") * item.getQuantity());
                        row.setQuantity(item.getQuantity());
                        products.add(row);
                    }
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public Product getSingleProduct(int id) {
        Product product = null;
        String query = "SELECT id, name, category, price, image, units, benefits FROM products WHERE id=?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, id);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    product = new Product();
                    product.setId(rs.getInt("id"));
                    product.setName(rs.getString("name"));
                    product.setCategory(rs.getString("category"));
                    product.setPrice(rs.getDouble("price"));
                    product.setImage(rs.getString("image"));
                    product.setUnits(rs.getString("units"));
                    product.setBenefits(rs.getString("benefits"));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return product;
    }

    public double getTotalCartPrice(ArrayList<Cart> cartList) {
        double sum = 0;
        if (cartList == null || cartList.isEmpty()) return sum;
        String query = "SELECT price FROM products WHERE id=?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            for (Cart item : cartList) {
                pst.setInt(1, item.getId());
                try (ResultSet rs = pst.executeQuery()) {
                    if (rs.next()) {
                        sum += rs.getDouble("price") * item.getQuantity();
                    }
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return sum;
    }

    public List<Product> getProductsBySeller(int sellerId) {
        List<Product> products = new ArrayList<>();
        String query = "SELECT id, name, category, price, image, units, benefits FROM products WHERE seller_id=?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, sellerId);
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setId(rs.getInt("id"));
                    p.setName(rs.getString("name"));
                    p.setCategory(rs.getString("category"));
                    p.setPrice(rs.getDouble("price"));
                    p.setImage(rs.getString("image"));
                    p.setUnits(rs.getString("units"));
                    p.setBenefits(rs.getString("benefits"));
                    products.add(p);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public boolean addProduct(Product product) {
        String query = "INSERT INTO products (name, category, price, image, units, benefits) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, product.getName());
            pst.setString(2, product.getCategory());
            pst.setDouble(3, product.getPrice());
            pst.setString(4, product.getImage());
            pst.setString(5, product.getUnits());
            pst.setString(6, product.getBenefits());
            return pst.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Product> getProductsByCategories(List<String> categories) {
        List<Product> products = new ArrayList<>();
        if (categories == null || categories.isEmpty()) return products;
        String placeholders = String.join(",", Collections.nCopies(categories.size(), "?"));
        String query = "SELECT id, name, category, price, image, units, benefits FROM products WHERE category IN (" + placeholders + ")";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            for (int i = 0; i < categories.size(); i++) {
                pst.setString(i + 1, categories.get(i));
            }
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setId(rs.getInt("id"));
                    p.setName(rs.getString("name"));
                    p.setCategory(rs.getString("category"));
                    p.setPrice(rs.getDouble("price"));
                    p.setImage(rs.getString("image"));
                    p.setUnits(rs.getString("units"));
                    p.setBenefits(rs.getString("benefits"));
                    products.add(p);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<Product> searchProducts(String keyword, String category) {
        List<Product> products = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) return products;
        StringBuilder query = new StringBuilder(
            "SELECT id, name, category, price, image, units, benefits FROM products WHERE (name LIKE ? OR category LIKE ? OR benefits LIKE ?)");
        if (category != null && !category.trim().isEmpty() && !category.equalsIgnoreCase("All categories")) {
            query.append(" AND category = ?");
        }
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query.toString())) {
            String pattern = "%" + keyword + "%";
            pst.setString(1, pattern);
            pst.setString(2, pattern);
            pst.setString(3, pattern);
            if (category != null && !category.trim().isEmpty() && !category.equalsIgnoreCase("All categories")) {
                pst.setString(4, category);
            }
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setId(rs.getInt("id"));
                    p.setName(rs.getString("name"));
                    p.setCategory(rs.getString("category"));
                    p.setPrice(rs.getDouble("price"));
                    p.setImage(rs.getString("image"));
                    p.setUnits(rs.getString("units"));
                    p.setBenefits(rs.getString("benefits"));
                    products.add(p);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return products;
    }
}