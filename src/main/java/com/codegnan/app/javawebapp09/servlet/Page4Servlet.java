package com.codegnan.app.javawebapp09.servlet;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

// Source code is decompiled from a .class file using FernFlower decompiler (from Intellij IDEA).
public class Page4Servlet extends HttpServlet {
    public Page4Servlet() {
    }

    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        String firstName = req.getParameter("fname");
        String lastName = req.getParameter("lname");
        if (firstName == null) {
            resp.sendRedirect("index.jsp");
        }

        out.println("<!DOCTYPE html>");
        out.println("<html lang=\"en\">");
        out.println("<head>");
        out.println("<meta charset=\"UTF-8\">");
        out.println("<title>Title</title>");
        out.println("</head>");
        out.println("<body>");
        out.println("<h1>Welcome to page 4</h1>");
        out.println("Welcome " + firstName + " " + lastName + "<br>");
        out.println("<a href='page1.jsp?fname=" + firstName + "'&lname=" + lastName + "'>Go to Page 1</a><br>");
        out.println("<a href='page2.jsp?fname=" + firstName + "'&lname=" + lastName + "'>Go to Page 2</a><br>");
        out.println("<a href='page3.jsp?fname=" + firstName + "'&lname=" + lastName + "'>Go to Page 3</a>");
        out.println("<a href=\"signOut.jsp\">Sign Out</a>");
        HttpSession session = req.getSession();
        out.println("<hr>");
        out.println("<p>");
        out.println("Is Session New? " + session.isNew() + "<br>");
        out.println("Session ID: " + session.getId() + "<br>");
        out.println("Session Created At:  " + new Date(session.getCreationTime()));
        out.println("</p>");
        out.println("</body>");
        out.println("</html>");
    }
}
