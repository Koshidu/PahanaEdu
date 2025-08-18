package com.mycompany.bookshop_backend.resources;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/bookshop?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";   // change if different
    private static final String PASS = "";       // set your real password

    static {
        try {
            // Explicitly load the MySQL driver (sometimes required in GlassFish/Payara)
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("MySQL Driver not found! Add mysql-connector-j to dependencies.");
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
