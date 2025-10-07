<%@ page import="java.sql.*" %>
<%@ page import="examfnl.Teacher" %>
<%@ page import="examfnl.TeacherDao" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Teacher Registration</title>
</head>
<body>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String msg = "";

    if (username != null && password != null) 
    {
    	Teacher t = new Teacher(username, password);
        int status = TeacherDao.registerTeacher(t);
        if (status > 0) 
        {
            msg = "Registration successful!";
        } else 
        {
            msg = "Registration failed!";
        }
    }
%>
<h2>Teacher Registration</h2>
<form method="post">
    Username: <input type="text" name="username" required><br>
    Password: <input type="password" name="password" required><br>
    <input type="submit" value="Register">
</form>
<p style="color:green;"><%= msg %></p>
</body>
</html>
