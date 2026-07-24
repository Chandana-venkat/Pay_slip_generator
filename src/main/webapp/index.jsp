<%@ page import="java.util.Date" %>

<%
    String cssClass = "default";
    //read cookies from request
    Cookie[] cookies = request.getCookies();
    //check if cookies are available
    if (cookies != null) {
        //search our web app cookie
        for (Cookie cookie : cookies) {
            //if cookie found, retrieve the value and perform the operation
            if (cookie.getName().equals("javawebapp09")) {
                String theme = cookie.getValue();

                if (theme.equals("darktheme")) {
                    cssClass = "dark";
                }
            }
        }
    }

    session.setAttribute("THEME", cssClass);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/mystyle.css">
    <title>Title</title>
</head>
<body class="<%= cssClass %>">
    <h1>Welcome to index.jsp</h1>

    <a href="signInForm.jsp">Sign In</a><br>
    <a href="incomeAmountForm.jsp">Generate Pay Slip</a>

    <hr>
    <p>
        Is Session New? <%= session.isNew() %><br>
        Session ID: <%= session.getId() %><br>
        Session Created At: <%= new Date(session.getCreationTime()) %>
    </p>

    <hr>
    <p>
      <a href="changeTheme.jsp">Switch to green Theme</a>

    </p>
</body>
</html>