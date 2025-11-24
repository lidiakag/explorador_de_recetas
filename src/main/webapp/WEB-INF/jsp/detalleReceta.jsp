<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Detalle de Receta</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<header>
    <h1>Explorador de Recetas</h1>
</header>

<div class="container">
    <h2>Detalle de la receta: ${nombreReceta}</h2>

    <!-- Si hay ingredientes, los mostramos -->
    <c:if test="${not empty ingredientes}">
        <h3>Ingredientes:</h3>
        <ul>
            <c:forEach var="ing" items="${ingredientes}">
                <li>${ing}</li>
            </c:forEach>
        </ul>
    </c:if>

    <!-- Si NO hay ingredientes, mostramos el mensaje -->
    <c:if test="${empty ingredientes}">
        <p class="mensaje-error">
            ${mensajeError}
        </p>
    </c:if>

    <p style="margin-top: 16px;">
        <a href="${pageContext.request.contextPath}/recetas">&larr; Volver a la lista de recetas</a>
    </p>
</div>

</body>
</html>