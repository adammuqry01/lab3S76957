<%-- 
    Document   : memberDirectory
    Created on : 14 Apr 2026, 4:44:48 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%@ include file="header.jsp" %>

        <h3>Club Member Directory</h3>

        <%
            ArrayList<String> members = new ArrayList<String>();

            members.add("Ali");
            members.add("Siti");
            members.add("Ahmad");
            members.add("Aina");
            members.add("Farah");
        %>

        <table border="1">
            <tr>
                <th>No</th>
                <th>Name</th>
            </tr>

            <%
                for (int i = 0; i < members.size(); i++) {
            %>
            <tr>
                <td><%= i + 1%></td>
                <td><%= members.get(i)%></td>
            </tr>
            <%
                }
            %>

        </table>

        <%@ include file="footer.jsp" %>
    </body>
</html>
