<%
    session.invalidate();

    Cookie cookie = new Cookie("javawebapp09", "");
    cookie.setMaxAge(0);
    cookie.setPath("/");

    response.addCookie(cookie);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Sign Out</title>
</head>
<body>
    <h2>Successfully Signed Out</h2>
    <a href="index.jsp">Home</a><br>
    <a href="signInForm.jsp">Sign In Again</a>
</body>
</html>