<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    if (session.getAttribute("teacher") == null) {
        response.sendRedirect("TeacherLogin.jsp");
        return;
    }
    String teacherName = (String) session.getAttribute("teacher");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Teacher Dashboard</title>
</head>
<body>
    <h2>Welcome, <%= teacherName %>!</h2>

    <ul>
        <li><a href="Questions.jsp">Add Question Paper</a></li>
        <li><a href="ViewQuestions.jsp">View/Edit/Delete Questions</a></li>
        <li><a href="Logout.jsp">Logout</a></li>
    </ul>
</body>
</html>
