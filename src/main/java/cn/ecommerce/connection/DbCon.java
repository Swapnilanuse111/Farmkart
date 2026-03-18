package cn.ecommerce.connection;

import java.sql.*;

public class DbCon {
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/farmkart", "root", "Swapnil@1706");
    }
}