<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Canciones</title>
</head>
<body>
    <h1>Lista de Canciones</h1>
    
    <a href="/canciones/formulario/agregar">Agregar Nueva Canción</a>
    
    <table>
        <thead>
            <tr>
                <th>Título</th>
                <th>Género</th>
                <th>Idioma</th>
                <th>Artista</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${canciones}" var="cancion">
                <tr>
                    <td>${cancion.titulo}</td>
                    <td>${cancion.genero}</td>
                    <td>${cancion.idioma}</td>
                    <td>${cancion.artista.nombre} ${cancion.artista.apellido}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    
    <a href="/artistas">Ir a artistas</a>
</body>
</html>