<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Explorador de Recetas</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<header>
    <h1>Explorador de Recetas</h1>
</header>

<div class="container">
    <h2>Lista de Recetas</h2>

    <ul>
        <c:forEach var="receta" items="${listaRecetas}">
            <li class="receta-item">
                <a href="${pageContext.request.contextPath}/recetas/${receta}">
                    ${receta}
                </a>
            </li>
        </c:forEach>
    </ul>
</div>

</body>
</html>
