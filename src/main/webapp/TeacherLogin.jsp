<%@ page import="java.sql.*" %>
<%@ page import="examfnl.Teacher" %>
<%@ page import="examfnl.TeacherDao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Teacher Login</title>
</head>
<body>
    <h2>Teacher Login</h2>

    <form method="post">
        Username: <input type="text" name="t_user" required><br>
        Password: <input type="password" name="t_pass" required><br>
        <input type="submit" value="Login">
    </form>

<%
    String username = request.getParameter("t_user");
    String password = request.getParameter("t_pass");

    if (username != null && password != null) {
        boolean valid = false;

        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

            PreparedStatement ps = con.prepareStatement("SELECT * FROM teacher WHERE t_user = ? AND t_pass = ?");
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) 
            {
                valid = true;
            }

            rs.close();
            ps.close();
            con.close();
        } 
        catch (Exception e) 
        {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }

        if (valid) {
            session.setAttribute("teacher", username);
            response.sendRedirect("Dashboard.jsp");
        } else {
            out.println("<p style='color:red;'>Invalid credentials!</p>");
        }
    }
%>

</body>
</html>
