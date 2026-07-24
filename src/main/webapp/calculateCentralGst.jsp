<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <h1>Welcome to Pay Slip Generator</h1>

    <%
        int income = (Integer) session.getAttribute("INCOME");
        int centralGstAmount = (income * 12) / 100;

        session.setAttribute("CENTRALGST", centralGstAmount);

        RequestDispatcher dispatcher = request.getRequestDispatcher("payslipGenerator.jsp");
        //dispatcher.forward(request, response);
        dispatcher.include(request, response);
    %>

    CentraL GST Calculated @ 12%<br><br>

    <a href="payslipGenerator.jsp">Generate Pay Slip</a>
</body>
</html>