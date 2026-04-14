<%-- 
    Document   : populateArray
    Created on : 14 Apr 2026, 3:03:48 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Step 1: Import Java API yang diperlukan --%>
<%@page import="java.util.*" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lab 3 - Task 3 (Table 3.1)</title>
        <style>
            table {
                width: 80%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            th {
                background-color: #555555; /* Warna kelabu gelap */
                color: white;
                padding: 10px;
                border: 1px solid black;
            }
            td {
                padding: 10px;
                text-align: center;
                border: 1px solid black;
            }
        </style>
    </head>
    <body>
        <center>
            <h1>MAKLUMAT JAWATANKUASA KELAB</h1>
            <hr size="3" color="black">
            
            <br>
            <h2>Table 3.1: Sales Data</h2>

            <%
                // Step 2: Menggunakan ArrayList untuk menyimpan data
                // Kita masukkan data mengikut baris (Salesman, Month, Sales)
                ArrayList<String[]> salesData = new ArrayList<String[]>();
                
                salesData.add(new String[]{"Adam", "January", "2500"});
                salesData.add(new String[]{"Kanye West", "February", "3000"});
                salesData.add(new String[]{"Drake", "March", "1500"});
                salesData.add(new String[]{"Playboi Carti", "April", "4200"});
                salesData.add(new String[]{"Don Toliver", "May", "2800"});
            %>

            <%-- Step 3: Bina jadual HTML --%>
            <table>
                <thead>
                    <tr>
                        <th>Bil.</th>
                        <th>Salesman</th>
                        <th>Month</th>
                        <th>Sales (RM)</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        // Step 4: Loop untuk paparkan data dari ArrayList
                        for(int i=0; i < salesData.size(); i++) {
                            String[] row = salesData.get(i);
                    %>
                    <tr>
                        <td><%= (i + 1) %></td>
                        <td><%= row[0] %></td>
                        <td><%= row[1] %></td>
                        <td><%= row[2] %></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            
            <br>
            <hr size="1" color="grey" width="80%">
            <p><i>Sistem Pengurusan Jualan &copy; 2026</i></p>
        </center>
    </body>
</html>