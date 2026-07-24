    <%
        //create a cookie
        Cookie cookie = new Cookie("javawebapp09", "darktheme");
        cookie.setMaxAge(60*60*24*30);
        //add cookie to the response
        response.addCookie(cookie);
        cookie.setPath("/");
    %>

    <%
        response.sendRedirect("index.jsp");
    %>