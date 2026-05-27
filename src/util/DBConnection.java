package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection con;

    public static Connection getConnection() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://13.233.193.99:3306/notes_sharing",
                "notesuser",
                "password123"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}