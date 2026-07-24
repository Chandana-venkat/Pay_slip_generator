<%@ page import="java.util.Date" %>

<%
    String cssClass = (String) session.getAttribute("THEME");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/mystyle.css">
    <title>Title</title>
</head>
<body class="<%= cssClass %>">
    <h1>Welcome to page1.jsp</h1>

    <%
        String firstName = request.getParameter("fname");
        String lastName = request.getParameter("lname");

        if (firstName == null) {
            response.sendRedirect("index.jsp");
        }
    %>

    Welcome <%= firstName + " " + lastName %><br>
    <a href="page2.jsp?fname=<%= firstName %>&lname=<%= lastName %>">Go to Page 2</a><br>
    <a href="page3.jsp?fname=<%= firstName %>&lname=<%= lastName %>">Go to Page 3</a><br>
    <a href="page4?fname=<%= firstName %>&lname=<%= lastName %>">Go to Page 4</a><br>
    <a href="signOut.jsp">Sign Out</a>

    <hr>
    <p>
        Is Session New? <%= session.isNew() %><br>
        Session ID: <%= session.getId() %><br>
        Session Created At: <%= new Date(session.getCreationTime()) %>
    </p>
</body>
</html>