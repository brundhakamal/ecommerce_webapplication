<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body{
background-image: url("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2x8zwQuEzdr0Hx0W8K9aLA0IbyCOZNLFMnw&s");
 background-repeat:no-repeat; 
 background-size: cover;
}
h1{
color:white;
padding-right: 20vh;
text-align: center;

}
div{
border:1px solid white;
border-radius:20px;
display:flex;
width:50vh;
height: 40vh;
margin:25vh 70vh;
padding:10px 20px;
background-color:purple;
}

h3{
color:black;
}
#button{
margin-left: 15vh;
background-color:  white;
padding: 10px 30px;
font-size: 20px;
border-radius: 30px;
}
#button:hover{
background-color: #1E90FF;
cursor:pointer;
}
#l2{
margin-left: 90px;
}
span{
padding:20px;
color:red;
font-size:20px;
font-weight:bold;
text-align: center;
}
a{
color:white;
}
</style>
</head>
<body>
<%
String message=(String)request.getAttribute("error message");
%>
<% 
if(message!=null)
{
%>
<span id="error"><%=message %></span>
<%
} 
%>
<%
String updatedmessage=(String)request.getAttribute("updatedmessage");
%>
<% 
if(updatedmessage!=null)
{
%>
<span id="hi"><%=updatedmessage %></span>
<%
} 
%>

<div>
<form action="login">
<h1 id="head">Log-in Access</h1>
<table>
<tbody>
<tr><td><h3>UserName </h3></td>
<td> <input type="text" name="username"required placeholder="enter user name" autocomplete="off"></td></tr>
<tr><td><h3>Password </h3></td>
<td><input type="password" name="password"required placeholder="enter password" autocomplete="off"></td></tr>
</tbody>
</table>
<a href="forgotpassword.jsp">forgot-password?</a><a href="employeeregister.jsp" id="l2">new-user?</a>
<input type="submit" value="log-in" id="button"><br>

</form>
</div>
<script>

setTimeout(function() {
	  let get = document.getElementById("hi");
	  if (get) {
	    get.style.display = "none";
	  }
	}, 2000);
	
setTimeout(function() {
	  let error = document.getElementById("error");
	  if (error) {
	   error.style.display = "none";
	  }
	}, 2000);

</script>
</body>
</html>