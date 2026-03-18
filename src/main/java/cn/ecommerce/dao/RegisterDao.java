package cn.ecommerce.dao;

import cn.ecommerce.connection.DbCon;
import cn.ecommerce.model.User;
import java.sql.*;

public class RegisterDao {

    public User userRegister(String name, String email, String password, String address) {
        User register = null;
        String query = "INSERT INTO users (name, email, password, address) VALUES (?, ?, ?, ?)";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query, PreparedStatement.RETURN_GENERATED_KEYS)) {
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, password);
            pst.setString(4, address);
            int affectedRows = pst.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = pst.getGeneratedKeys()) {
                    if (rs.next()) {
                        register = new User();
                        register.setId(rs.getInt(1));
                        register.setName(name);
                        register.setEmail(email);
                        register.setPassword(password);
                        register.setAddress(address);
                    }
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return register;
    }
}