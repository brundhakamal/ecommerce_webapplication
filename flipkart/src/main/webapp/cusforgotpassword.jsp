<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body{
background-image:url("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSA5WkbWL9Q2Cud2ZjU1pCYJDTswyWjccnULA&s");
 background-repeat:no-repeat; 
 background-size: cover;
}

form {
  display: flex;
  justify-content: center;
  margin-top: 40vh;
  
}

table {
  border-collapse: separate;
  border-spacing: 15px;
  background-color:black;
  padding: 20px 30px;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
  border-radius: 20px;

}

h2 {
  margin: 0;
  font-size: 18px;
  color: white;
}

input[type="text"] {
  padding: 10px;
  width: 250px;
  border: 1px solid #ccc;
  border-radius: 5px;
  font-size: 16px;
}


input[type="submit"] {
  padding: 10px 20px;
  background-color:#1E90FF;;
  color: white;
  font-size: 16px;
  border: none;
  border-radius: 5px;
  cursor: pointer;

}
input[type="submit"]:hover {
  background-color: #45a049;
}
#id{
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
 String message=(String)request.getAttribute("errormessage");
%>
<%
if(message!=null){
%>
<h1 id="id"><%=message %></h1>
<%
}
%>
<form action="forgotpassword">
<table>
<tbody>
<tr><td><h2>Customer Id: </h2></td>
<td> <input type="text" name="id"  required></td></tr><br>
<tr>
<td id="submit"><input type="submit" value="submit"></td></tr>
</tbody>
</table>
</form>
<script>
setTimeout(function() {
	  let error = document.getElementById("id");
	  if (error) {
	   error.style.display = "none";
	  }
	}, 2000);
	</script>
</body>
</html>