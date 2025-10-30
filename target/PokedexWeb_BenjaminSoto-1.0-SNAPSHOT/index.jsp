<%-- 
    Document   : index
    Created on : 30 oct 2025, 1:43:37 a.m.
    Author     : benja
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Agregar </title>
        <link rel="stylesheet" href="index_styles.css"/>
    </head>
    <body>
        <div class="form-container">
        <h1>Introduce los datos del pokemon que quieres atrapar</h1>
        <form action="pokemonServlet" method="POST">
            
            <label for="nombre">Nombre</label>
            <input id="nombre" name="nombre" type="text" placeholder="Ej. Pikachu">
            
            <label for="tipo">Tipo</label>
            <input id="tipo" name="tipo" type="text" placeholder="Ej. Eléctrico">
            
            <label for="numero">Número</label>
            <input id="numero" name="numero" type="text" placeholder="Ej. 25">
            
            <label for="urlImagen">URL de la imagen</label>
            <input id="urlImagen" name="urlImagen" type="text" placeholder="https://...">
            
            <input value="Atrapalo" name="Enviar" type="submit">
        </form>
        <c:if test="${error!=null}">
            <span><c:out value="${error}"/></span>
        </c:if>
        </div>
    </body>
</html>
