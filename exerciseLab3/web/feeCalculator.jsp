<%-- 
    Document   : feeCalculator
    Created on : 14 Apr 2026, 4:43:59 pm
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

<h3>Membership Fee Calculator</h3>

<form method="post">
    Number of Activities:
    <input type="number" name="activities" required>
    <input type="submit" value="Calculate">
</form>

<%
    String act = request.getParameter("activities");

    if (act != null) {
        int activities = Integer.parseInt(act);
        double total = activities * 10.0;
%>

<p>Total Fee: RM <%= String.format("%.2f", total) %></p>

<%
    }
%>

<%@ include file="footer.jsp" %>
    </body>
</html>
