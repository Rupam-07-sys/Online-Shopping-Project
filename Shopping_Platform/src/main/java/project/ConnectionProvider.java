package project;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionProvider {
    public static Connection getCon() {
        try {
            String url = System.getenv("DB_URL");
            String user = System.getenv("DB_USER");
            String password = System.getenv("DB_PASSWORD");

            if (url == null || url.isBlank()
                    || user == null || user.isBlank()
                    || password == null) {
                throw new IllegalStateException(
                    "Database configuration is missing. Set DB_URL, DB_USER, and DB_PASSWORD.");
            }

            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            System.err.println("Could not connect to the configured database.");
            e.printStackTrace();
            return null;
        }
    }
}
