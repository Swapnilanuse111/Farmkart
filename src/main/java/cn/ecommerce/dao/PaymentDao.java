package cn.ecommerce.dao;

import cn.ecommerce.connection.DbCon;
import cn.ecommerce.model.Payment;
import java.sql.*;

public class PaymentDao {

    public boolean processPayment(Payment payment) {
        String query = "INSERT INTO payments (user_id, amount, payment_method, billing_address) VALUES (?, ?, ?, ?)";
        try (Connection con = DbCon.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, payment.getUserId());
            ps.setDouble(2, payment.getAmount());
            ps.setString(3, payment.getPaymentMethod());
            ps.setString(4, payment.getBillingAddress());
            return ps.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }
}