<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="${sessionScope.locale}" />

<!DOCTYPE html>
<html lang="${sessionScope.locale.language}">
<head>
    <fmt:setBundle basename="messages"/>
    <title><fmt:message key="msg.title"/></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>

<body>

<header class="cabecera">
    <div class="logo">
        <span class="logo-icono">TL</span>
        <span>Ticket Logger</span>
    </div>

    <nav class="menu">
        <a href="${pageContext.request.contextPath}/index.jsp">Inicio</a>
        <a href="${pageContext.request.contextPath}/regions">Comunidades Autónomas</a>
        <a href="${pageContext.request.contextPath}/provinces">Provincias</a>
        <a href="${pageContext.request.contextPath}/user">Usuarios</a>
    </nav>

    <div class="opciones">
        <form action="${pageContext.request.contextPath}/changeLanguage" method="get">
            <select name="lang" onchange="this.form.submit()">
                <option value="en" ${sessionScope.locale.language == 'en' ? 'selected' : ''}>English</option>
                <option value="es" ${sessionScope.locale.language == 'es' ? 'selected' : ''}>Español</option>
            </select>
        </form>
        <span class="usuario-icono">●</span>
    </div>
</header>

<main class="contenedor">
