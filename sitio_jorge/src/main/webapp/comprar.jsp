<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.agencia.config.Conexion" %>
<%
    String usuarioCedula = (String) session.getAttribute("usuario_cedula");
    String paquete = request.getParameter("paquete");
    String precioStr = request.getParameter("precio");

    if (usuarioCedula == null || paquete == null || precioStr == null) {
        response.sendRedirect("productos.jsp");
        return;
    }

    double precio = Double.parseDouble(precioStr);
    Connection conn = null;
    PreparedStatement pstmt = null;
    boolean compraExitosa = false;
    String errorMsg = "";

    try {
        conn = Conexion.getConnection();
        String sql = "INSERT INTO pedidos (cedula, paquete, precio) VALUES (?, ?, ?)";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, usuarioCedula);
        pstmt.setString(2, paquete);
        pstmt.setDouble(3, precio);
        
        pstmt.executeUpdate();
        compraExitosa = true;
    } catch (Exception e) {
        compraExitosa = false;
        errorMsg = e.getMessage();
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gracias por tu compra</title>
    <style>
        body { background-color: #0d0221; color: white; font-family: 'Segoe UI', sans-serif; text-align: center; padding-top: 100px; }
        .box { background: #1a083d; border: 2px solid #00ffcc; padding: 50px; display: inline-block; border-radius: 20px; box-shadow: 0 0 40px rgba(0, 255, 204, 0.2); max-width: 500px; }
        h1 { color: #00ffcc; margin-top: 0; }
        .btn { display: inline-block; margin-top: 30px; padding: 15px 35px; background: #bc13fe; color: white; text-decoration: none; font-weight: bold; border-radius: 50px; transition: 0.3s; text-transform: uppercase; }
        .btn:hover { background: #ff00ff; box-shadow: 0 0 20px #ff00ff; transform: scale(1.05); }
    </style>
</head>
<body>

    <% if (compraExitosa) { %>
        <div class="box">
            <h1>¡Muchas gracias por su compra!</h1>
            <p>Hemos recibido correctamente la solicitud del <strong><%= paquete %></strong>.</p>
            <p>Tu selección ha sido registrada en nuestro sistema con un valor de <strong>$<%= precioStr %></strong>.</p>
            <p>Nos pondremos en contacto contigo pronto.</p>
            <a href="productos.jsp" class="btn">Volver al catálogo</a>
        </div>
    <% } else { %>
        <div class="box" style="border-color: #ff4d4d;">
            <h1 style="color: #ff4d4d;">Error en la transacción</h1>
            <p>Lo sentimos, hubo un inconveniente al procesar tu compra.</p>
            <p style="color: #ccc; font-family: monospace; font-size: 0.9em;"><%= errorMsg %></p>
            <a href="productos.jsp" class="btn" style="background: #ff4d4d;">Regresar</a>
        </div>
    <% } %>

</body>
</html>