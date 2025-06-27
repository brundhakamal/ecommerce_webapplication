<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap");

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
.container{
    max-width: 1200px;
    padding: 4rem;
    margin: auto;
    width: 100%;
   
}
h2.title{
    font-size: 1.1rem;
    font-weight: 500;
    margin-bottom: 1.5rem;
    color: white;
}
.shop-content{
    display: grid;
    grid-template-columns: repeat(auto-fit,minmax(220px,auto));
    gap: 1.5rem;
    justify-content: center;
    align-content: center;
}

.food-box{
    position: relative;
    background-color: white;
    padding: 10px;
    box-shadow: 0 1px 4px rgba(40,37,37,0.1);
    border-radius: 4px;
    margin-top: 1vh;
}
.pic{
overflow: hidden;
}
.pic:hover img{
    transform:scale(1.5);

}
.food-img{
    transition: 0.1s;
    aspect-ratio: 1/1;
    object-fit: cover;
}
.food-title{
    font-size: 1rem;
    font-weight: 600;
    color: red;
  
  padding-bottom: 30px;
  text-align: center;
}


.add-cart:hover{
    background-color: rgba(255,0,0,0.786);
}

  
    .carousel-item {
      transition: transform 0.5s ease-in-out;
        max-width: 100%;
  max-height: 100%;
  object-fit: contain;  
      
    } 
    .carousel-inner {
    width: 100%;
  border-radius: 10px;
/*   overflow:scroll; */
  margin-top: -6.5vh;
  height:30vh;
padding:0px -1px;

}

 body{
 background-image: url("https://th.bing.com/th/id/OIP.jZfmDbSPOfZQosYm2kSP0wHaEo?w=240&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7");
 background-size: cover;
 background-repeat: no-repeat;
 font-family:sans-serif;
margin:0px;
padding:0px;
 } 
#nav  nav{
background-color: blue;
justify-content:flex-end;
display:flex;
align-items: center;
height: 70px;
padding-right: 20px;
margin:0px;
padding-top: 0px;
 
}
a  img{
  height: 70px;
  width: 70px;
  background-color: white;
  border-radius: 50%;
  display: inline-block;
  margin: 0px;
  }
  h2{
justify-content:flex-start;
color:white;
margin-right: 150vh;
}
nav img:hover {
  transform: scale(1.1);
}

#main {
  text-align: center;
  margin-top: 50px;
}

button {
  background-color: #4CAF50; 
  color: white;       
  padding: 15px 32px; 
  margin: 10px;  
  border: none; 
  border-radius: 4px; 
  cursor: pointer;        
  font-size: 16px; 
  transition: background-color 0.3s; 
}

button:hover {
  background-color: #45a049;
}

  </style>
</head>
<body>
<%
String message=(String)request.getAttribute("message");
if(message!=null){
%>
<span><%=message%></span>
<%
}
%>
<div id="nav">
<nav><h2>Home Page</h2> <a href="#" id="hi"><img  src="data:image/jpeg;base64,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"></a></nav>
</div>

<div class="container mt-5">
  <div id="carouselExampleSlidesOnly" class="carousel slide" data-bs-ride="carousel">
    <div class="carousel-inner">
      <div class="carousel-item.active">
        <img src="data:image/jpeg;base64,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ETEo/lpwGOyPGvEjnbtT4633en7ic7dqfHR7vT9xETEo/lpwGOyPGvEnnbtT4633en7ijnbtT46Pd6fuIiYlH8tOAx2R414jnbtT4633en7ic7dqfHW+70/cRExKP5acBjsjxrxHO3anx0e70/cTnbtT4633en7iImJR/LTgMdkeNeI527U+Ot93p+4nO3anx0e70/cRExKP5acBjsjxrxHO3anx0e70/cTnbtT4633en7iImJR/LTgMdkeNeI527U+Oj3en7innbtT4633en7iImJR/LTgMdkeNeJHO3anx0e70/cTnbtT46Pd6fuIiYlH8tOAx2R414k87dqfHW+70/cUc7dqfHW+70/cRExKP5acBjsjxrxHO3anx0e70/cTnbtT4633en7iImJR/LTgMdkeNeI527U+Ot93p+4nO3anx1vu9P3ERMSj+WnAY7I8a8Rzt2p8db7vT9xOdu1Pjo93p+4iJiUfy04DHZHjXiOdu1Pjo93p+4nO3anx0e70/cRExKP5acBjsjxrxJ527U+Ot93p+4o527U+Oj3en7iImJR/LTgMdkeNeJPO3anx1vu9P3FHO3anx0e70/cRExKP5acBjsjxrxHO3anx0e70/cU87dqfHW+70/cRExKP5acBjsjxrxI527U+Ot93p+4nO3anx0e70/cRExKP5acBjsjxrxHO3anx0e70/cTnbtT46Pd6fuIiYlH8tOAx2R414jnbtT4633en7ic7dqfHR7vT9xETEo/lpwGOyPGvEc7dqfHR7vT9xOdu1Pjo93p+4iJiUfy04DHZHjXiOdu1Pjo93p+4nO3anx1vu9P3ERMSj+WnAY7I8a8Rzt2p8db7vT9xOdu1Pjrfd6fuIiYlH8tOAx2R414jnbtT46Pd6fuKedu1Pjrfd6fuIiYlH8tOAx2R414jnbtT4633en7ijnbtT4633en7iImJR/LTgMdkeNeJPO3anx1vu9P3FHOzak/8A1rfXT0/cRF6kKOv+CcBjsjxrxNTPLU1dRPUTOD553OklcA1oLjoTYWCIizKmDc1NBhRcL7l0n//Z" class="d-block w-100" alt="...">
      </div>
      <div class="carousel-item ">
        <img src="https://th.bing.com/th/id/OIP.bgagR84ZovoZDl4sYhzs_AHaDF?w=305&h=145&c=7&r=0&o=5&dpr=1.3&pid=1.7" class="d-block w-100" alt="...">
      </div>
      <div class="carousel-item" >
    <img  src="https://th.bing.com/th/id/OIP.x0FfAhULpU1O1qZyBMppFwHaFL?rs=1&pid=ImgDetMain">
    </div>
    </div>
  </div>
    </div>
    <div class="container">
        <div class="shop-content">
            <div class="food-box">
                <div class="pic">
                    <img src="https://th.bing.com/th/id/OIP.x5MJYFPqpxtAiekISEw-2wHaIi?w=208&h=240&c=7&r=0&o=5&dpr=1.3&pid=1.7" class="food-img">
                </div>
                <h2 class="food-title">womens_wear</h2>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://th.bing.com/th/id/OIP.f1KxjZ5_r4v2kpPlwGQFBgHaEz?w=249&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7"class="food-img">
                </div>
                 <h2 class="food-title">mens_wear</h2>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://th.bing.com/th/id/OIP.GmcpQpOjM1bWqwovYKneYwHaHc?w=89&h=89&c=1&rs=1&qlt=90&r=0&dpr=1.3&pid=InlineBlock" class="food-img">
                </div>
                <h2 class="food-title">cosmetics</h2>
            </div>
           
            <div class="food-box">
                <div class="pic">
                    <img src="https://th.bing.com/th/id/OIP.EUouL3i00bJbjK4S-2hxDwHaEK?w=317&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" class="food-img">
                </div>
                <h2 class="food-title">womens_slippers</h2>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://th.bing.com/th/id/OIP.ct19CHLGG_5T7fkTD28WDQAAAA?w=267&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" class="food-img">
                </div>
                 <h2 class="food-title">mens_shoes</h2>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSr_omdzCN_9qLHF0Kdm8tGyeRRZjc8kFw4tQ&s" class="food-img">
                </div>
                <h2 class="food-title">kids_toys</h2>
            </div>
            <div class="food-box">
                <div class="pic">
                 <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTu6LzUpbR5CN6Al9KY7pbIVBNxO0DSQRkCvw&s" class="food-img">
                </div>
                <h2 class="food-title">Home_Decorations</h2>
            </div>
            <div class="food-box">
                <div class="pic">
                 
                 <img src="https://th.bing.com/th/id/OIP.HjkMHn2JI8GVzIRF4DBSOQHaFP?w=208&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7">
              
                </div>
                 <h2 class="food-title">kids wear</h2>
            </div>
            </div>
       <div id="main">
<a href="#" id="add"><button id="b1">Add Products</button></a>
<a href="#" id="remove"><button id="b3">Remove Products</button></a><br>
<a href="#" id="update"><button id="b2">Update Products</button></a>
</div>
    </div>
    
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
</body>
</html>