package com.fashionstore.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static Connection connection = null;

    public static Connection getConnection() {
        try {
            if (connection == null || connection.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                // Note: Change username and password according to your local MySQL configuration
                connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/fashion_store", "root", "root");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return connection;
    }
}
