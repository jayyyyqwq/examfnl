<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    String redirectPage = "index.jsp"; 

   
    if (session.getAttribute("teacher") != null) 
    {
        redirectPage = "TeacherLogin.jsp";
    } else if (session.getAttribute("student") != null) 
    {
    	
        redirectPage = "StudentLogin.jsp";
    }

    
    session.invalidate();
    response.sendRedirect(redirectPage);
%>
