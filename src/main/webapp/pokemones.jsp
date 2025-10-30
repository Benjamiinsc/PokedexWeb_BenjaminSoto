<%-- 
    Document   : pokemon
    Created on : 30 oct 2025, 1:44:21 a.m.
    Author     : benja
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista de pokemones</title>
        <link rel="stylesheet" href="pokemones_styles.css"/>
    </head>
    <body>
        <div class="container">
            <h1>Tu Pokedex!!!</h1>
            <table class="pokemon-table">
                <thead>
                    <tr>
                        <th>Nombre</th>
                        <th>Tipo</th>
                        <th>Número</th>
                        <th>Imagen</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="pokemon" items="${lista_pokemones}">
                        <tr>
                            <td>${pokemon.nombre}</td>
                            <td>${pokemon.tipo}</td>
                            <td>#${pokemon.numero}</td>
                            <td><img src="${pokemon.urlImagen}" alt="Imagen de ${pokemon.nombre}"></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <div class="button-container">
                <button onclick="window.location.href = 'index.jsp'" class="btn">
                    Atrapar otro Pokémon
                </button>
            </div>
        </div>
    </body>
</html>
