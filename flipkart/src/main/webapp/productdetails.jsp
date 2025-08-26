<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>add_product_details</title>
</head>
<style>
div{
text-align: center;
border:1px solid black;
}
</style>
<body>
<%
String productmessage=(String)session.getAttribute("addproductmessage");
if(productmessage!=null){
 %>
 <h1><%=productmessage %></h1>
<%
}
 %>
<form action="productdetails" >
<div>
<table>
<tbody>
<tr><td><h2>Product-Id</h2></td>
<td> <input type="text" name="id"  required placeholder="enter product id" autofocus class="box"></td></tr>
<tr><td><h2>Product-Name</h2></td>
<td><input type="text" name="name"required placeholder="enter product Name"  class="box"></td></tr>
<tr><td> <h2>Product-Price</h2></td>
<td> <input type="number" name="price"  required placeholder="enter product price" pattern=(0-9){10}  class="box"></td>
</tr>
<tr>
<td><h2>image-url</h2></td>
<td>
<input type="text" name="image" required placeholder="image url" class="box"></td>
</tr>
 </tbody>
  </table>
  <input type="submit" value="submit" id="button">
</div>
</form>
</body>
</html>