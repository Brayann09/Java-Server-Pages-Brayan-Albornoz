<%-- 
    Document   : index
    Created on : 9/03/2026, 11:07:44 a. m.
    Author     : Brayan Albornoz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Ingreso de datos</title>
</head>
<body>

<h2>Ingrese su nombre</h2>

<form name="Name Input Form" action="response.jsp">
    Nombre:
    <input type="text" name="name" value="" />
    <br><br>

    Fecha de nacimiento:
    <input type="date" name="birthDate" />
    <br><br>

    <input type="submit" value="Enviar" />
</form>

</body>
</html>
