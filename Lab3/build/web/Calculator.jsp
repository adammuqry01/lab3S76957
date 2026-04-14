<%-- 
    Document   : Calculator
    Created on : 14 Apr 2026, 2:36:50 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lab 3 - Task 2</title>
    </head>
    <body bgcolor="#87CEEB" text="grey">
        <center>
            <h2>Basic calculator program in JSP</h2>
            
            <%-- Java Scriptlet untuk memproses data --%>
            <%
                String num1 = "0", num2 = "0";
                int result = 0;
                String op = "+";
                char opchar = op.charAt(0);

                // Mengambil nilai input daripada form
                if (request.getParameter("op") != null) {
                    op = request.getParameter("op");
                    opchar = op.charAt(0);
                    num1 = request.getParameter("operand1");
                    num2 = request.getParameter("operand2");

                    // Logik pengiraan matematik mengikut pilihan operasi
                    switch(opchar){
                        case '0': 
                            result = Integer.parseInt(num1) + Integer.parseInt(num2); 
                            break;
                        case '1': 
                            result = Integer.parseInt(num1) - Integer.parseInt(num2); 
                            break;
                        case '2': 
                            result = Integer.parseInt(num1) * Integer.parseInt(num2); 
                            break;
                        case '3': 
                            result = Integer.parseInt(num1) / Integer.parseInt(num2); 
                            break;
                        case '4': 
                            result = Integer.parseInt(num1) % Integer.parseInt(num2); 
                            break;
                    }
                }
            %>

            <%-- HTML Form untuk menerima input --%>
            <form method="get" name="f1">
                <input type="text" size="20" name="operand1" value="<%= num1 %>" />
                
                <select name="op" size="1">
                    <option value="0" <%= op.equals("0") ? "selected" : "" %>>+</option>
                    <option value="1" <%= op.equals("1") ? "selected" : "" %>>-</option>
                    <option value="2" <%= op.equals("2") ? "selected" : "" %>>*</option>
                    <option value="3" <%= op.equals("3") ? "selected" : "" %>>/</option>
                    <option value="4" <%= op.equals("4") ? "selected" : "" %>>%</option>
                </select>
                
                <input type="text" size="20" name="operand2" value="<%= num2 %>" />
                <br><br>
                <input type="submit" value="Calculate"/>
            </form>

            <br>
            <%-- Memaparkan hasil pengiraan --%>
            <h3>Result = <%= result + "" %></h3>
            
        </center>
    </body>
</html>