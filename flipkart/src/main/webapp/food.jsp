<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
    <style>
    @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap");
*{
    font-family:'poppins',sans-serif;
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}
body{
    background-color: grey;
}
header{
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 40px;
    z-index: 99;
    background-color: rgb(102, 27, 27);
}

.nav{
    max-width:1200px ;
    margin: auto;
    width: 100%;
    height: 50px;
    display: flex;
    justify-content: space-between;
   align-items: center;
}
.logo{
    font-size: 1.1rem;
    text-decoration: none;
    font-weight: 500;
    text-transform: uppercase;
    color: white;
}
.box{
    color:white;
    width: 30px;
    height: 30px;
    text-align: center;
    position: relative;
}
#cart-count{
    position: absolute;
    background-color:grey;
    justify-content: end;
    top: -8px;
    padding: 3px;
    height: 20px;
    width: 20px;
    line-height: 20px;
    border-radius: 50%;
    z-index: 99;
}
#cart-icon{
    font-size: 1.5rem;
    cursor: pointer;
    padding-top:10px ;
    justify-content: end;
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
    border-radius: 3px;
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
}
.food-price{
    font-weight: 500;
}
.add-cart{
    position: absolute;
    bottom: 0;
    right: 0;
    background-color: green;
    color: white;
    padding: 10px;
    font-size: 1.1rem;
    cursor: pointer;
    transition: 0.5s;
}
.add-cart:hover{
    background-color: rgba(255,0,0,0.786);
}
</style>
</head>
<!---ionicons-->
<body>
    <header>
    <div class="nav">
        <a href="#" class="logo"> <ion-icon name="fast-food-outline"></ion-icon> food delight</a>
    <div class="box">
        <div id="cart-count">0</div>
        <ion-icon name="cart-outline" id="cart-icon"></ion-icon></div>
    </div>
    <div class="cart">
        <div class="cart-title">cart items</div>
        <div class="cart-content">
            <div class="cart-box"></div>
        </div>
    </div>
    </header>
    <div class="container">
        <h2 class="title">discover the best food</h2>
        <div class="shop-content">
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxu2PO9N9yZ7JSI-PyptENsXmOWa1_1IPL7A&s" alt="" class="food-img">
                </div>
                <h2 class="food-title">gobi plain</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline"class="add-cart" id="cart-icon"></ion-icon>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRa2cl23eUxjoGd2nylH56w78cc1dUxZHmEKQ&s" alt="" class="food-img">
                </div>
                <h2 class="food-title">chicken plain</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline" class="add-cart"id="cart-icon"></ion-icon>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxu2PO9N9yZ7JSI-PyptENsXmOWa1_1IPL7A&s" alt="" class="food-img">
                </div>
                <h2 class="food-title">gobi plain</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline"class="add-cart" id="cart-icon"></ion-icon>
            </div>
           
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOeQ1V9ewZMSu9IYKaBY-B6FDg8djaWz_fIA&s"alt="" class="food-img">
                </div>
                <h2 class="food-title">butterplain</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline" class="add-cart"id="cart-icon"></ion-icon>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxu2PO9N9yZ7JSI-PyptENsXmOWa1_1IPL7A&s" alt="" class="food-img">
                </div>
                <h2 class="food-title">gobi plain</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline"class="add-cart" id="cart-icon"></ion-icon>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ431fhKKSLaUszLSj8obZOBeK9NcdcJkHmfA&s"alt="" class="food-img">
                </div>
                <h2 class="food-title">plain masala dosa</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline" id="cart-icon"class="add-cart"></ion-icon>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxu2PO9N9yZ7JSI-PyptENsXmOWa1_1IPL7A&s" alt="" class="food-img">
                </div>
                <h2 class="food-title">plainmasala</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline" class="add-cart" id="cart-icon"></ion-icon>
            </div>
            <div class="food-box">
                <div class="pic">
                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxu2PO9N9yZ7JSI-PyptENsXmOWa1_1IPL7A&s" alt="" class="food-img">
                </div>
                <h2 class="food-title">plaindosa</h2>
                <span class="food-price">rs.40</span>
                <ion-icon name="cart-outline" class="add-cart"id="cart-icon"></ion-icon>
            </div>
            </div>
    </div>
   <script src="../js/web1.js"></script> 
</body>
</html>