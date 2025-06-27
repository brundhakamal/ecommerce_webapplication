<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
#loginfirst{
padding:20px;
color:red;
font-size:20px;
font-weight:bold;
text-align: center;
}
</style>
</head>
<body>
<%
 ResultSet result=(ResultSet) request.getAttribute("resultset");
%>
<%
int id=0;
String name=null;
Long mobno=0l;
if(result !=null){
while(result.next()){
	id=result.getInt(1);
	name=result.getString(2);
	mobno=result.getLong(3);
}
%>
<table>
<tbody>
<tr><td>EMP-ID:</td>
<td><h1><%=id %></h1></td>
</tr>
<tr><td>EMP-NAME:</td>
<td><h1><%=name%></h1></td>
</tr>
<tr><td>MOBILE NO</td>
<td><h1><%= mobno%></h1></td>
</tr>
</tbody>
</table>
<form action="logout">
<input type="submit" value="logout">
</form>
<% 
}
else{
%>
<h1 id="loginfirst"> details are not present make sure about login </h1>
<%
RequestDispatcher requestDispatcher =request.getRequestDispatcher("employeelogin.jsp");
requestDispatcher.include(request, response);
}
%>

<script >
setTimeout(function() {
	  let get = document.getElementById("loginfirst");
	  if (get) {
	    get.style.display = "none";
	  }
	}, 2000);
</script>
</body>
</html>