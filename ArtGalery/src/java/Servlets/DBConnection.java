package Servlets;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    
    // Database credentials
    private static final String URL = "jdbc:mysql://localhost:3307/artgallery"; 
    private static final String USER = "dseuser";  
    private static final String PASSWORD = "2002";  

    // Static method to get connection
    public static Connection getConnection() throws SQLException {
        try {
            // Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Driver not found!", e);
        }

        // Return connection
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
