<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@page import="java.sql.ResultSet"%>
<%@page import= "java.io.IOException"%>
<%@page	import ="java.sql.Connection"%>
<%@page	import= "java.sql.DriverManager"%>
<%@page	import= "java.sql.PreparedStatement"%>
<%@page	import= "java.sql.ResultSet"%>
<%@page	import= "java.sql.SQLException"%>

<%@page	import= "javax.servlet.RequestDispatcher"%>
<%@page	import= "javax.servlet.ServletException"%>
<%@page	import= "javax.servlet.annotation.WebServlet"%>
<%@page	import= "javax.servlet.http.HttpServlet"%>
<%@page	import="javax.servlet.http.HttpServletRequest"%>
<%@page	import= "javax.servlet.http.HttpServletResponse"%>
<%@page	import= "javax.servlet.http.HttpSession"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* nav */
#nav  nav {
	background-color: blue;
	display: flex;
	align-items: center;
	height: 70px;
	padding-right: 20px;
	margin: 0px;
	padding-top: 0px;
}

nav img:hover {
	transform: scale(1.1);
}

#hi  img {
	height: 70px;
	width: 70px;
	background-color: white;
	border-radius: 50%;
	display: inline-block;
	margin-left: 131vh;
	justify-content:flex-end;
}

#bye img {
	justify-content: flex-start;
	height: 50px;
	margin-right: 50vh;
	padding: 5px;
	width: 120px;
}

#cart-icon {
	font-size: 1.5rem;
	cursor: pointer;
}

.box {
	color: white;
	width: 30px;
	height: 30px;
	text-align: center;
	font-size: 28px;
	cursor: pointer;
	margin-right: 40vh;
}
/* slide */
.carousel-item {
	transition: transform 5s ease, opacity .5s ease-out;
}

body {
	background-repeat: no-repeat;
	background-size: cover;
	cursor: pointer;
	width: 100%;
	padding: 0px;
	margin: 0px;
}

img {
	width: 100%;
	height: 40vh;
}

button {
	padding: 10px;
	font-size: 20px;
	background-color: #F5F5F5;
	margin: 60vh 60vh 0 85vh;
	border-radius: 26px;
}

button:hover {
	cursor: pointer;
}

#searchBar {
	width: 500px;
	padding: 8px;
	margin-bottom: 10px;
	margin-right: 90vh;
}



/* products */

#nav .box{
    color:white;
    width: 30px;
    height: 30px;
    text-align: center;
    position: relative;
    justify-content:flex-end;
}

img{
    width: 100%;
}
.container {
  display: flex;
  flex-direction: row; /* changed from column to row */
  flex-wrap: wrap;     /* optional, wraps to next line if needed */
  max-width: 1200px;
  width: 100%;
  padding-top: 0px;
  background-color: silver;
  justify-content: center; /* optional: centers items horizontally */
  gap: 1rem;               /* optional: space between items */
}

   
}
.shop-content {
  display: flex;
  flex-direction: row;
  flex-wrap: wrap;       /* wrap to next line if needed */
  gap: 1rem;
  justify-content: center;
  align-items: flex-start;
}


.box-box{
    position: relative;
    background-color: white;
    padding: 10px;
    box-shadow: 0 1px 4px rgba(40,37,37,0.1);
    border-radius: 6px;
    margin-top: 1vh;
}
.pic{
overflow: hidden;
}
.pic:hover img{
    transform:scale(1.5);

}
.product-img{
    transition: 0.1s;
    aspect-ratio: 1/1;
    object-fit: cover;
}
.products-title{
    font-size: 1rem;
    font-weight:bold;
    color: black;
    padding-top:20px;
  padding-bottom: 40px;
  text-align: center;
}
#main {
  text-align: center;
  margin-top: 50px;
}
#loginfirst{
 color:red;
 font-weight: bold;
}


</style>
</head>
<body>
	<div id="nav">
		<nav>
			<a href="customerhome.jsp" id="bye"><img alt=""
				src="https://th.bing.com/th/id/OIP.0p4lQsPY12JYMHc9msMKVQHaCi?w=336&h=119&c=7&r=0&o=5&dpr=1.3&pid=1.7"
				id="logo"></a>
			<a href="displayemployeeprofile.jsp" id="hi"> 
			<img src="data:image/jpeg;base64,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"></a>
	</nav>
	</div>
	<!-- slide -->
	<div id="carouselExampleInterval" class="carousel slide"
		data-bs-ride="carousel">
		<div class="carousel-inner">
			<div class="carousel-item active" data-bs-interval="10000">
				<img
					src="https://th.bing.com/th/id/OIP.YgU01xlpgfxX8KpAdg7JCwHaB8?w=332&h=92&c=7&r=0&o=5&dpr=1.3&pid=1.7"
					class="d-block w-100" alt="...">
			</div>
			<div class="carousel-item" data-bs-interval="2000">
				<img
					src="https://th.bing.com/th/id/OIP.Q4ZIg__4Bm5hGsJduX9DcgHaDQ?w=325&h=153&c=7&r=0&o=5&dpr=1.3&pid=1.7"
					class="d-block w-100" alt="...">
			</div>
			<div class="carousel-item">
				<img
					src="https://th.bing.com/th/id/OIP.lYEboizsEwy4zKxG1MMNDAHaB2?w=337&h=87&c=7&r=0&o=5&dpr=1.3&pid=1.7"
					class="d-block w-100" alt="...">
			</div>
		</div>
	</div> 
	<%
	ResultSet productexecute=null;
		try {
			Class.forName("org.postgresql.Driver");
			Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb?user=postgres&password=root");
			PreparedStatement preparestatement= connection.prepareStatement("select * from product");
			 productexecute=preparestatement.executeQuery();
			/* req.setAttribute("resultset", productexecute); */
				/* RequestDispatcher requestdispatcher=req.getRequestDispatcher("customerhome.jsp");
				requestdispatcher.forward(req, resp); */
		} 
		catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
/* 	   
	ResultSet details = (ResultSet) request.getAttribute("productexecute"); */
	%>
	<%
	int pro_id = 0;
	String pro_name = null;
	Double pro_price = 0.0;
	if (productexecute != null) {
		while (productexecute.next()) {
			pro_id = productexecute.getInt(1);
			pro_name = productexecute.getString(2);
			pro_price = productexecute.getDouble(3);
	%>


	 <div class="container">
		<div class="shop-content">
			<div class="box-box">
				<div class="pic">
					<a href="#"> <img src="#" class=>
					</a>
				</div>
				<h2 class="products-title"><%=pro_name %></h2>
				<h2 class="price"><%=pro_price %></h2>
			</div>
		</div>
	</div> 
	<%
	}
	}
	%>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>