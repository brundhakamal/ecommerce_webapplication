<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body{
background-image: url("https://image.slidesdocs.com/responsive-images/docs/introducing-blue-technology-the-next-evolution-of-intelligent-artificial-intelligence-and-sensing-technology-page-border-background-word-template_487f8167c0__1131_1600.jpg");
 background-repeat:no-repeat; 
 background-size: cover;
}
#head{
color: white;
margin-left: 17vh;
}
div{
  border:1px solid white;
  background-color:4B0082;
   margin-left: 70vh;
   margin-top:10vh;
   width: 50vh;
   padding: 20px;
}
#button{
 margin-left: 20vh;
 padding: 9px 15px;
 font-size: 20px;
 border-radius: 10px;
}
#button:hover{
background-color: #1E90FF;
}
h2{
color:aqua;
}
.box{
padding:8px;
}

</style>
</head>
<body>

<form action="cusregister">
<div>
<h1 id="head">SIGN-UP </h1>
<table>
<tbody>
<tr><td><h2>Emp-Id</h2></td>
<td> <input type="text" name="id"  required placeholder="enter employee id" autofocus class="box"></td></tr>
<tr><td><h2>Emp-Name</h2></td>
<td><input type="text" name="name"required placeholder="enter employee Name"  class="box"></td></tr>
<tr><td> <h2>Mobile-No</h2></td>
<td> <input type="number" name="mobno"  required placeholder="enter employee Mobile no" pattern=(0-9){10}  class="box"></td></tr>
<tr><td><h2 >UserName</h2></td>
<td> <input type="text" name="username"  required placeholder="enter username" autocomplete="off"  class="box"></td></tr>
<tr><td> <h2 >Password</h2>
<td><input type="text" name="password"  required placeholder="enter password" autocomplete="off"  class="box"></td></tr>
 </tbody>
  </table>
  <input type="submit" value="submit" id="button">
</div>
</form>
</body>
</html>