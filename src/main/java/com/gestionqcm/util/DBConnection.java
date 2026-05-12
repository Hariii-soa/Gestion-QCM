
package com.gestionqcm.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL      = "jdbc:postgresql://localhost:5432/gestion_qcm";
    private static final String USER     = "hariii_soa";
    private static final String PASSWORD = "221020R@koto";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver PostgreSQL introuvable !");
        }
    }
}
