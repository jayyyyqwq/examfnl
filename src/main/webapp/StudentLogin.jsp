<%@ page import="examfnl.StudentDao" %>
<%@ page import="examfnl.Student" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String message = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Student student = StudentDao.validateStudent(username, password);
        if (student != null) 
        {
            session.setAttribute("student", username);
            response.sendRedirect("StudentDashboard.jsp");
            return;
        } 
        else 
        {
            message = "Invalid username or password!";
        }

    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Login</title>
</head>
<body>
    <h2>Student Login</h2>

    <form method="post">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        <input type="submit" value="Login">
    </form>

    <br><b style="color:red;"><%= message %></b>
</body>
</html>
