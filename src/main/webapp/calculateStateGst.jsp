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
        int stateGstAmount = (income * 9) / 100;

        session.setAttribute("STATEGST", stateGstAmount);

        RequestDispatcher dispatcher = request.getRequestDispatcher("calculateCentralGst.jsp");
        //dispatcher.forward(request, response);
        dispatcher.include(request, response);
    %>

    State GST Calculated @ 9%<br><br>

    <a href="calculateCentralGst.jsp">Calculate Central GST</a>
</body>
</html>