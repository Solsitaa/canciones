<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle del Artista</title>
</head>
<body>
    <h1>Detalle del Artista</h1>
    
    <p><strong>Nombre:</strong> ${artista.nombre}</p>
    <p><strong>Apellido:</strong> ${artista.apellido}</p>
    <p><strong>Biografía:</strong> ${artista.biografia}</p>
    <p><strong>Fecha de creación:</strong> ${artista.fechaCreacion}</p>
    <p><strong>Fecha de actualización:</strong> ${artista.fechaActualizacion}</p>
    
    <h2>Canciones del Artista</h2>
    <c:choose>
        <c:when test="${empty artista.canciones}">
            <p>Este artista no tiene canciones registradas.</p>
        </c:when>
        <c:otherwise>
            <ul>
                <c:forEach items="${artista.canciones}" var="cancion">
                    <li>${cancion.titulo} - ${cancion.genero}</li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>
    
    <a href="/artistas">Volver a lista de artistas</a>
</body>
</html>