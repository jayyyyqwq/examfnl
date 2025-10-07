<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String action = request.getParameter("action");
    String qidStr = request.getParameter("qid");
    int qid = Integer.parseInt(qidStr);

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

    if ("delete".equals(action)) {
        PreparedStatement ps = con.prepareStatement("DELETE FROM question WHERE q_id=?");
        ps.setInt(1, qid);
        ps.executeUpdate();
        ps.close();
        con.close();
        response.sendRedirect("ViewQuestions.jsp");
        return;
    }

    PreparedStatement ps = con.prepareStatement("SELECT * FROM question WHERE q_id=?");
    ps.setInt(1, qid);
    ResultSet rs = ps.executeQuery();

    String scode = "", question = "", op1 = "", op2 = "", op3 = "", op4 = "", ans = "";
    if (rs.next()) {
        scode = rs.getString("scode");
        question = rs.getString("question");
        op1 = rs.getString("op1");
        op2 = rs.getString("op2");
        op3 = rs.getString("op3");
        op4 = rs.getString("op4");
        ans = rs.getString("ans");
    }

    rs.close();
    ps.close();
    con.close();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Question</title>
</head>
<body>
<h2>Edit Question</h2>

<form action="UpdateQuestion.jsp" method="post">
    <input type="hidden" name="q_id" value="<%= qid %>">
    Subject Code: <input type="text" name="scode" value="<%= scode %>"><br>
    Question: <textarea name="question"><%= question %></textarea><br>
    Option 1: <input type="text" name="op1" value="<%= op1 %>"><br>
    Option 2: <input type="text" name="op2" value="<%= op2 %>"><br>
    Option 3: <input type="text" name="op3" value="<%= op3 %>"><br>
    Option 4: <input type="text" name="op4" value="<%= op4 %>"><br>
    Correct Answer: <input type="text" name="ans" value="<%= ans %>"><br>
    <input type="submit" value="Update">
</form>

</body>
</html>
