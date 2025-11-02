<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Canción</title>
</head>
<body>
    <h1>Agregar Nueva Canción</h1>
    
    <form:form action="/canciones/procesa/agregar" method="post" modelAttribute="cancion">
        <div>
            <form:label path="titulo">Título:</form:label>
            <form:input path="titulo"/>
            <form:errors path="titulo" cssClass="error"/>
        </div>
        
        <div>
            <form:label path="genero">Género:</form:label>
            <form:input path="genero"/>
            <form:errors path="genero" cssClass="error"/>
        </div>
        
        <div>
            <form:label path="idioma">Idioma:</form:label>
            <form:input path="idioma"/>
            <form:errors path="idioma" cssClass="error"/>
        </div>
        
        <div>
            <label for="artistaId">Artista:</label>
            <select name="artistaId" id="artistaId" required>
                <option value="">Seleccione un artista</option>
                <c:forEach items="${artistas}" var="artista">
                    <option value="${artista.id}">${artista.nombre} ${artista.apellido}</option>
                </c:forEach>
            </select>
        </div>
        
        <button type="submit">Agregar Canción</button>
    </form:form>
    
    <a href="/canciones">Cancelar</a>
</body>
</html>