<%@ page import="java.sql.*" %>
<%
    int qid = Integer.parseInt(request.getParameter("q_id"));
    String scode = request.getParameter("scode");
    String question = request.getParameter("question");
    String op1 = request.getParameter("op1");
    String op2 = request.getParameter("op2");
    String op3 = request.getParameter("op3");
    String op4 = request.getParameter("op4");
    String ans = request.getParameter("ans");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

    PreparedStatement ps = con.prepareStatement("UPDATE question SET scode=?, question=?, op1=?, op2=?, op3=?, op4=?, ans=? WHERE q_id=?");
    ps.setString(1, scode);
    ps.setString(2, question);
    ps.setString(3, op1);
    ps.setString(4, op2);
    ps.setString(5, op3);
    ps.setString(6, op4);
    ps.setString(7, ans);
    ps.setInt(8, qid);

    ps.executeUpdate();

    ps.close();
    con.close();

    response.sendRedirect("ViewQuestions.jsp");
%>
