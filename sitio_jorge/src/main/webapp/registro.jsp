<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.agencia.config.Conexion" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Procesando Registro...</title>
    <style>
        body { background-color: #0d0221; color: white; font-family: 'Segoe UI', sans-serif; text-align: center; padding-top: 80px; }
        .msj-error { color: #ff4d4d; border: 2px solid #ff4d4d; padding: 30px; display: inline-block; border-radius: 15px; background: #1a083d; max-width: 600px; box-shadow: 0 0 20px rgba(255, 77, 77, 0.3); }
        a.btn-volver { display: inline-block; margin-top: 20px; padding: 10px 20px; background: #bc13fe; color: white; text-decoration: none; font-weight: bold; border-radius: 5px; transition: 0.3s; }
        a.btn-volver:hover { background: #ff00ff; box-shadow: 0 0 15px #ff00ff; }
    </style>
</head>
<body>
<%
    String cedula = request.getParameter("cedula");
    String provincia = request.getParameter("provincia");
    String nombre = request.getParameter("nombre_completo");
    String negocio = request.getParameter("nombre_negocio");
    String correo = request.getParameter("correo");
    String contrasena = request.getParameter("contrasena");

    // Bloqueo por seguridad ante llamadas directas a la URL
    if (cedula == null || cedula.trim().isEmpty()) {
        out.println("<script>");
        out.println("alert('⚠️ Acceso no válido.');");
        out.println("window.location.href='login.jsp';");
        out.println("< /script>");
        return;
    }

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        conn = Conexion.getConnection();
        String sql = "INSERT INTO usuarios (cedula, provincia, nombre_completo, nombre_negocio, correo, contrasena) VALUES (?, ?, ?, ?, ?, ?)";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, cedula);
        pstmt.setString(2, provincia);
        pstmt.setString(3, nombre);
        pstmt.setString(4, negocio);
        pstmt.setString(5, correo);
        pstmt.setString(6, contrasena);

        pstmt.executeUpdate();

        out.println("<script>");
        out.println("alert('🚀 ¡Registro exitoso! Cliente guardado en la base de datos.');");
        out.println("window.location.href='login.jsp';");
        out.println("</script>");

    } catch (Exception e) {
        String errorMsg = e.getMessage() != null ? e.getMessage().replace("'", "\\'").replace("\n", " ").replace("\r", " ") : "Error desconocido";
        
        out.println("<div class='msj-error'>");
        out.println("<h2 style='margin-top: 0;'>❌ Ocurrió un problema</h2>");
        out.println("<p>No se pudo guardar el registro en la relación «usuarios»:</p>");
        out.println("<p style='color: #ccc; font-family: monospace; text-align: left; background: #000; padding: 10px; border-radius: 5px;'>" + e.getMessage() + "</p>");
        out.println("<a href='javascript:history.back()' class='btn-volver'>⬅ Volver al formulario</a>");
        out.println("</div>");
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>
</body>
</html>