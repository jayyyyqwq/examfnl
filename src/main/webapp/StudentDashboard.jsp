<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    if (session.getAttribute("student") == null) {
        response.sendRedirect("StudentLogin.jsp");
        return;
    }
    String studentName = (String) session.getAttribute("student");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
</head>
<body>
    <h2>Welcome, <%= studentName %>!</h2>

    <ul>
        <li><a href="Exam.jsp">Take Exam</a></li>
        <li><a href="Result.jsp">View Result</a></li>
        <li><a href="Logout.jsp">Logout</a></li>
    </ul>
</body>
</html>
