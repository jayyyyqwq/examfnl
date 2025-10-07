<%@ page import="java.sql.*, java.util.*, examfnl.QuestionDao, examfnl.Question" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String subcode = request.getParameter("scode"); 
    int score = 0;
    int total = 0;

    if (subcode != null && !subcode.isEmpty()) {
        List<Question> questions = QuestionDao.getQuestionsBySubcode(subcode);

        for (Question q : questions) {
            total++;
            String selectedAnswer = request.getParameter("q" + q.getQ_id());
            if (selectedAnswer != null && selectedAnswer.equals(q.getAns())) {
                score++;
            }
        }

        
        try {
            Connection con = QuestionDao.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO result(subcode, result) VALUES(?, ?)");
            ps.setString(1, subcode);
            ps.setInt(2, score);
            ps.executeUpdate();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("Error storing result: " + e.getMessage());
        }
    } else {
        out.println("Subject code not found.");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Exam Result</title>
</head>
<body>
    <h2>Exam Completed</h2>
    <p>Subject Code: <%= subcode %></p>
    <p>Your Score: <%= score %> / <%= total %></p>
    <br>
    <a href="StudentDashboard.jsp">Back to Dashboard</a>
</body>
</html>

