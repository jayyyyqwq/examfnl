<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="examfnl.QuestionDao, examfnl.Question" %>
<%@ page import="java.io.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Questions</title>
</head>
<body>
    <h2>Add a New Question</h2>

    <form method="post">
        Question ID: <input type="text" name="q_id" required><br>
        Subject Code: <input type="text" name="scode" required><br>
        Question: <textarea name="question" rows="3" cols="40" required></textarea><br>
        Option 1: <input type="text" name="op1" required><br>
        Option 2: <input type="text" name="op2" required><br>
        Option 3: <input type="text" name="op3" required><br>
        Option 4: <input type="text" name="op4" required><br>
        Correct Answer: <input type="text" name="ans" required><br><br>
        <input type="submit" value="Add Question">
    </form>

<%
    String qid = request.getParameter("q_id");
    if (qid != null) {
        int q_id = Integer.parseInt(request.getParameter("q_id"));
        String scode = request.getParameter("scode");
        String question = request.getParameter("question");
        String op1 = request.getParameter("op1");
        String op2 = request.getParameter("op2");
        String op3 = request.getParameter("op3");
        String op4 = request.getParameter("op4");
        String ans = request.getParameter("ans");

        Question q = new Question(q_id, scode, question, op1, op2, op3, op4, ans);
        int status = QuestionDao.addQuestion(q);


        if (status > 0) {
%>
            <p style="color:green;">Question added successfully!</p>
<%
        } else {
%>
            <p style="color:red;">Failed to add question.</p>
<%
        }
    }
%>
</body>
</html>
