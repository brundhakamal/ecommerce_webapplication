<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%><%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f7f7f7;
            padding: 20px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        table {
            width: 80%;
            margin: auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #f3f3f3;
            color: #333;
        }
        img {
            max-width: 100px;
            height: auto;
        }
        .total {
            text-align: right;
            padding: 20px;
            font-size: 18px;
            color: #000;
        }
    </style>
</head>
<body>

<h1>Your Cart</h1>

<table>
    <tr>
       <th>Product Id</th>
        <th>Product Image</th>
        <th>Product Name</th>
        <th>Price (Rs.)</th>
        <th>Remove</th>
    </tr>

<%
    double total = 0.0;
    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb", "postgres", "root");
		PreparedStatement preparestatement= con.prepareStatement("select * from cart");
		ResultSet execute=preparestatement.executeQuery();

        while (execute.next()) {
        	int id=execute.getInt("product_id");
            String name = execute.getString("product_name");
            double price =execute.getDouble("product_price");
            String image = execute.getString("image");
            total += price;
%>
    <tr>
    <td><%= id %></td>
        <td><img src="<%= image %>" alt="Product Image"></td>
        <td><%= name %></td>
        <td><%= price %></td>
       <td> <form action="removecart" method="get">
            <input type="hidden" name="pro_id" value="<%= id %>">
            <input type="submit" value="Remove">
        </form></td>
    </tr>
<%
        }
        con.close();
    } catch (Exception e) {
        out.println("<tr><td colspan='3'>Error fetching cart data</td></tr>");
        e.printStackTrace();
    }
%>
</table>

<div class="total">
    <strong>Total Price: Rs. <%= String.format("%.2f", total) %></strong>
</div>


</body>
</html>