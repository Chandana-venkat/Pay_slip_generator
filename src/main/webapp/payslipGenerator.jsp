<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <h1>Welcome to Pay Slip Generator</h1>

    <h3>Here is your payslip:</h3>

    <%
        int income = (Integer) session.getAttribute("INCOME");
        int incomeTaxAmount = (Integer) session.getAttribute("INCOMETAX");
        int stateGstAmount = (Integer) session.getAttribute("STATEGST");
        int centralGstAmount = (Integer) session.getAttribute("CENTRALGST");
        int netPay = income - incomeTaxAmount - stateGstAmount -  centralGstAmount;
    %>

    Monthly Income: &#x20B9; <%= income %><br>
    Income Tax: &#x20B9; <%= incomeTaxAmount %><br>
    State GST: &#x20B9; <%= stateGstAmount %><br>
    Central GST: &#x20B9; <%= centralGstAmount %><br>
    <b>Net Pay: &#x20B9; <%= netPay %></b>
</body>
</html>