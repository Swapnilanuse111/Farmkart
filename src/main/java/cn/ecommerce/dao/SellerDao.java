package cn.ecommerce.dao;

import cn.ecommerce.connection.DbCon;
import cn.ecommerce.model.User;
import java.sql.*;

public class SellerDao {

    public User getSellerById(int id) {
        User seller = null;
        String query = "SELECT * FROM users WHERE id = ?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, id);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    seller = new User();
                    seller.setId(rs.getInt("id"));
                    seller.setName(rs.getString("name"));
                    seller.setEmail(rs.getString("email"));
                    seller.setPhone(rs.getString("phone"));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return seller;
    }
}