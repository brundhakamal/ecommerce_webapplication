<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String productmessage=(String)session.getAttribute("removeproductmessage");
if(productmessage!=null){
 %>
 <h1><%=productmessage %></h1>
<%
}
 %>

<form action="removeproductdetails">
<div>
<table>
<tbody>
<tr><td><h2>Product-Id:</h2></td>
<td> <input type="text" name="id"  required placeholder="enter product id" autofocus class="box"></td></tr>

 </tbody>
  </table>
  <input type="submit" value="Remove" id="button">
</div>
</form>
</body>
</html>