<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
    <h1>Welcome to Pay Slip Generator</h1>

    <%
        int income = Integer.parseInt(request.getParameter("amount"));
        int incomeTaxAmount = 0;

        if ((income >= 100000) && (income <= 199999)) {
            incomeTaxAmount = (income * 10) / 100;
        } else if ((income >= 200000) && (income <= 299999)) {
            incomeTaxAmount = (income * 20) / 100;
        }

        session.setAttribute("INCOME", income);
        session.setAttribute("INCOMETAX", incomeTaxAmount);

        RequestDispatcher dispatcher = request.getRequestDispatcher("calculateStateGst.jsp");
        //dispatcher.forward(request, response);
        dispatcher.include(request, response);
    %>

    Income Tax Calculated<br><br>

    <a href="calculateStateGst.jsp">Calculate State GST</a>
</body>
</html>