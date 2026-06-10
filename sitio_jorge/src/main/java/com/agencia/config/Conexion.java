package com.agencia.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    // Configurado con el puerto activo 5433
    private static final String URL = "jdbc:postgresql://localhost:5433/agencia_bd";
    private static final String USER = "postgres";
    private static final String PASSWORD = "159753";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver PostgreSQL no encontrado en el proyecto", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}