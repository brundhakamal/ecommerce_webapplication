package flipkart;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class SearchBar extends HttpServlet {
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	String productname=req.getParameter("value");
	System.out.println(productname);
	try {
		Class.forName("org.postgresql.Driver");
		Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb?user=postgres&password=root");
		PreparedStatement preparestatement= connection.prepareStatement("select *from product where product_name=?");
		preparestatement.setString(1, productname);

	ResultSet execute=preparestatement.executeQuery();
		if(execute!=null) {
			req.setAttribute("searchproduct","execute");
		RequestDispatcher  reqdispatcher=req.getRequestDispatcher("customerhome.jsp");
		reqdispatcher.include(req, resp);
		}
	
	} catch (ClassNotFoundException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
   
}
}
