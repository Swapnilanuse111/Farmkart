package cn.ecommerce.dao;

import cn.ecommerce.connection.DbCon;
import cn.ecommerce.model.Order;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDao {

    public boolean insertOrder(Order order) {
        String query = "INSERT INTO orders (p_id, u_id, o_quantity, o_date) VALUES (?, ?, ?, ?)";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, order.getId());
            pst.setInt(2, order.getUid());
            pst.setInt(3, order.getQuantity());
            pst.setString(4, order.getDate());
            return pst.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Order> userOrders(int userId) {
        List<Order> orders = new ArrayList<>();
        String query = "SELECT o.o_id, o.p_id, o.o_quantity, o.o_date, p.name, p.category, p.price " +
                       "FROM orders o INNER JOIN products p ON o.p_id = p.id " +
                       "WHERE o.u_id = ? ORDER BY o.o_id DESC";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, userId);
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderId(rs.getInt("o_id"));
                    order.setId(rs.getInt("p_id"));
                    order.setUid(userId);
                    order.setQuantity(rs.getInt("o_quantity"));
                    order.setDate(rs.getString("o_date"));
                    order.setName(rs.getString("name"));
                    order.setCategory(rs.getString("category"));
                    order.setPrice(rs.getDouble("price"));
                    orders.add(order);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public void cancelOrder(int orderId) {
        String query = "DELETE FROM orders WHERE o_id = ?";
        try (Connection con = DbCon.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, orderId);
            pst.executeUpdate();
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}