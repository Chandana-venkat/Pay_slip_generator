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
    <h1>Welcome to signInForm.jsp</h1>
    <form action="signIn.jsp" method="post">
        First Name <input type="text" name="fname"><br>
        Last Name <input type="text" name="lname"><br>
        <button type="submit">Sign In</button>
    </form>

    <hr>
    <p>
        Is Session New? <%= session.isNew() %><br>
        Session ID: <%= session.getId() %><br>
        Session Created At: <%= new Date(session.getCreationTime()) %>
    </p>
</body>
</html>