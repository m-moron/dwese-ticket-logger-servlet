
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:setLocale value="${sessionScope.locale}" />

<!DOCTYPE html>
<html lang="${sessionScope.locale.language}">
<head>
    <!-- Esta directiva debe ir dentro del head si se usan mensajes en el <title> -->
    <fmt:setBundle basename="messages"/>
    <title><fmt:message key="msg.title"/></title>
</head>

<body>

<header>
    <h1>Ticket Logger</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/">Inicio</a> |
        <a href="${pageContext.request.contextPath}/regions">Comunidades Autónomas</a> |
        <a href="${pageContext.request.contextPath}/provinces">Provincias</a> |
        <a href="${pageContext.request.contextPath}/user">Usuarios</a>
    </nav>
</header>

<hr>

<!-- Esta directiva debe ir dentro del body para que tenga efecto sobre todos los mensajes del body -->
<form action="${pageContext.request.contextPath}/changeLanguage" method="get">
    <label for="lang">Idioma:</label>
    <select name="lang" id="lang" onchange="this.form.submit()">
        <c:choose>
            <c:when test="${sessionScope.locale.language == 'en'}">
                <option value="en" selected>English</option>
            </c:when>
            <c:otherwise>
                <option value="en">English</option>
            </c:otherwise>
        </c:choose>

        <c:choose>
            <c:when test="${sessionScope.locale.language == 'es'}">
                <option value="es" selected>Español</option>
            </c:when>
            <c:otherwise>
                <option value="es">Español</option>
            </c:otherwise>
        </c:choose>
    </select>
</form>
