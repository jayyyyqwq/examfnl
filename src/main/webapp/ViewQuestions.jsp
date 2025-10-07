<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Questions</title>
</head>
<body>

<h2>All Added Questions</h2>

<table border="1">
    <tr>
        <th>Q. No</th>
        <th>Subject Code</th>
        <th>Question</th>
        <th>Option 1</th>
        <th>Option 2</th>
        <th>Option 3</th>
        <th>Option 4</th>
        <th>Correct Answer</th>
        <th>Actions</th>
    </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM question");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            int qid = rs.getInt("q_id");
%>
    <tr>
        <td><%= qid %></td>
        <td><%= rs.getString("scode") %></td>
        <td><%= rs.getString("question") %></td>
        <td><%= rs.getString("op1") %></td>
        <td><%= rs.getString("op2") %></td>
        <td><%= rs.getString("op3") %></td>
        <td><%= rs.getString("op4") %></td>
        <td><%= rs.getString("ans") %></td>
        <td>
            <a href="ManageQuestion.jsp?action=edit&qid=<%= rs.getInt("q_id") %>">✏️ Edit</a> |
            <a href="ManageQuestion.jsp?action=delete&qid=<%= rs.getInt("q_id") %>" onclick="return confirm('Are you sure you want to delete this?');">🗑️ Delete</a>
        </td>
    </tr>
<%
        }
        con.close();
    } 
	catch (Exception e) 
	{
        out.println("Error: " + e.getMessage());
    }
%>

</table>

</body>
</html>
