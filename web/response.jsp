<%-- 
    Document   : response
    Created on : 9/03/2026, 11:38:00 a. m.
    Author     : Brayan Albornoz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.Period"%>
<%@page import="java.time.LocalTime"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:useBean id="mybean" class="test.NameHandler" scope="session" />
<jsp:setProperty name="mybean" property="name" />
<jsp:setProperty name="mybean" property="birthDate" />

<%
    int hora = LocalTime.now().getHour();
    request.setAttribute("horaActual", hora);

    int edad = 0;
    String birthDate = mybean.getBirthDate();

    if (birthDate != null && !birthDate.isEmpty()) {
        LocalDate fechaNacimiento = LocalDate.parse(birthDate);
        edad = Period.between(fechaNacimiento, LocalDate.now()).getYears();
    }

    request.setAttribute("edadCalculada", edad);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Respuesta</title>
</head>
<body>

    <c:choose>
        <c:when test="${horaActual >= 5 && horaActual < 12}">
            <h2>Buenos dias, <jsp:getProperty name="mybean" property="name" /></h2>
        </c:when>
        <c:when test="${horaActual >= 12 && horaActual < 18}">
            <h2>Buenas tardes, <jsp:getProperty name="mybean" property="name" /></h2>
        </c:when>
        <c:otherwise>
            <h2>Buenas noches, <jsp:getProperty name="mybean" property="name" /></h2>
        </c:otherwise>
    </c:choose>

    <p><strong>Nombre:</strong> <jsp:getProperty name="mybean" property="name" /></p>
    <p><strong>Fecha de nacimiento:</strong> <jsp:getProperty name="mybean" property="birthDate" /></p>
    <p><strong>Edad:</strong> ${edadCalculada} años</p>

</body>
</html>