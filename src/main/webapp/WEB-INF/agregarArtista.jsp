<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Artista</title>
</head>
<body>
    <h1>Agregar Nuevo Artista</h1>
    
    <form:form action="/artistas/procesa/agregar" method="post" modelAttribute="artista">
        <div>
            <form:label path="nombre">Nombre:</form:label>
            <form:input path="nombre"/>
            <form:errors path="nombre" cssClass="error"/>
        </div>
        
        <div>
            <form:label path="apellido">Apellido:</form:label>
            <form:input path="apellido"/>
            <form:errors path="apellido" cssClass="error"/>
        </div>
        
        <div>
            <form:label path="biografia">Biografía:</form:label>
            <form:textarea path="biografia" rows="5" cols="50"/>
            <form:errors path="biografia" cssClass="error"/>
        </div>
        
        <button type="submit">Agregar Artista</button>
    </form:form>
    
    <a href="/artistas">Cancelar</a>
</body>
</html>