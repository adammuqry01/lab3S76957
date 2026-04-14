<%-- 
    Document   : registerClub
    Created on : 14 Apr 2026, 4:40:40 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%@ include file="header.jsp" %>
        <h3>Club Registration Form</h3>

<form action="processRegistration.jsp" method="post">
    Name: <input type="text" name="name" required><br><br>

    Matric Number: <input type="text" name="matric" required><br><br>

    Select Club:
    <select name="club">
        <option value="Programming Club">Programming Club</option>
        <option value="Multimedia Club">Multimedia Club</option>
        <option value="Robotics Club">Robotics Club</option>
    </select>

    <br><br>
    <input type="submit" value="Register">
</form>

<%@ include file="footer.jsp" %>
    </body>
</html>
