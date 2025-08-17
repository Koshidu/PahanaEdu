package com.mycompany.bookshop_backend.resources;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/bookshop";
    private static final String USER = "root"; // change as per your mysql user
    private static final String PASS = "";     // change as per your mysql password

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}