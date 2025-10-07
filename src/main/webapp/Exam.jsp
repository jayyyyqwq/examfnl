<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="examfnl.QuestionDao, examfnl.Question" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String selectedCode = request.getParameter("scode");
    List<Question> questions = null;
    if (selectedCode != null && !selectedCode.isEmpty()) {
        questions = QuestionDao.getQuestionsBySubcode(selectedCode);
    }

    List<String> subjectCodes = QuestionDao.getAllSubjectCodes();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Take Exam</title>
</head>
<body>
    <h2>Take Exam</h2>
    <form method="get" action="Exam.jsp">
        Select Subject Code:
        <select name="scode">
            <option value="">-- Select --</option>
            <%
                for(String code : subjectCodes) {
            %>
                <option value="<%= code %>" <%= (code.equals(selectedCode) ? "selected" : "") %>>
                    <%= code %>
                </option>
            <%
                }
            %>
        </select>
        <input type="submit" value="Start Exam">
    </form>

    <%
        if (questions != null && !questions.isEmpty()) {
    %>
        <hr>
        <form method="post" action="Result.jsp">
            <input type="hidden" name="scode" value="<%= selectedCode %>">
            <%
                for (Question q : questions) {
            %>
                <div>
                    <p><b>Q<%= q.getQ_id() %>:</b> <%= q.getQuestion() %></p>
                    <input type="radio" name="q<%= q.getQ_id() %>" value="<%= q.getOp1() %>"> <%= q.getOp1() %><br>
                    <input type="radio" name="q<%= q.getQ_id() %>" value="<%= q.getOp2() %>"> <%= q.getOp2() %><br>
                    <input type="radio" name="q<%= q.getQ_id() %>" value="<%= q.getOp3() %>"> <%= q.getOp3() %><br>
                    <input type="radio" name="q<%= q.getQ_id() %>" value="<%= q.getOp4() %>"> <%= q.getOp4() %><br>
                </div><br>
            <%
                }
            %>
            <input type="submit" value="Submit Answers">
        </form>
    <%
        } else if (selectedCode != null) {
    %>
        <p>No questions found for subject code: <%= selectedCode %></p>
    <%
        }
    %>
</body>
</html>
