<%-- 
    Document   : processCalculateCarLoan
    Created on : 14 Apr 2026, 3:30:38 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Result Car Loan</title>
    </head>
    <body style="text-align: center; font-family: sans-serif; padding-top: 50px;">
        <%
            // Ambil data dari HTML
            String amountStr = request.getParameter("loanAmount");
            String periodStr = request.getParameter("loanPeriod");
            
            if(amountStr != null && periodStr != null) {
                double loanAmount = Double.parseDouble(amountStr);
                int years = Integer.parseInt(periodStr);
                double interestRate = 0.03; // 3% Interest
                
                // Pengiraan Mudah: (Amount + Interest) / Months
                double totalInterest = loanAmount * interestRate * years;
                double totalPayable = loanAmount + totalInterest;
                double monthlyInstallment = totalPayable / (years * 12);
        %>
            <h2>Loan Summary</h2>
            <p>Total Loan: RM <%= String.format("%.2f", loanAmount) %></p>
            <p>Loan Period: <%= years %> Years</p>
            <hr width="200">
            <h3>Monthly Repayment: RM <%= String.format("%.2f", monthlyInstallment) %></h3>
        <%
            }
        %>
        <br>
        <a href="calculateCarLoan.html">Back to Calculator</a>
    </body>
</html>
