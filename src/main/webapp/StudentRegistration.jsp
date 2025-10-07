<%@ page import="examfnl.StudentDao" %>
<%@ page import="examfnl.Student" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String message = "";
    if ("POST".equalsIgnoreCase(request.getMethod()))
    {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Student s = new Student(username, password);
        int status = StudentDao.registerStudent(s);
        
        if (status > 0) 
        {
            message = "Student registered successfully!";
        } 
        else
        {
            message = "Registration failed! Username might already exist.";
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration</title>
</head>
<body>
    <h2>Student Registration</h2>

    <form method="post">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        <input type="submit" value="Register">
    </form>

    <br><br>
    <b style="color:green;"><%= message %></b>

    <br><br>
    <form action="StudentLogin.jsp">
        <input type="submit" value="Go to Login Page">
    </form>
</body>
</html>
