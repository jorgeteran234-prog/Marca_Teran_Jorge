<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate(); // Elimina los datos guardados en memoria del servidor
    response.sendRedirect("index.jsp");
%>