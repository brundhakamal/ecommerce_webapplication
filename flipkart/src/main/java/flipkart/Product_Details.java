package flipkart;

import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/productdetails")
public class Product_Details  extends HttpServlet{

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		   String product_id= req.getParameter("id");
		   String Product_name= req.getParameter("name");
		   String product_price=req.getParameter("price");
		   String image_url = req.getParameter("image");
		   
			try {
				Class.forName("org.postgresql.Driver");
				Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb?user=postgres&password=root");
				PreparedStatement preparestatement= connection.prepareStatement("insert into product values(?,?,?,?)");
				int pro_id=Integer.parseInt(product_id);
				preparestatement.setInt(1, pro_id);
				preparestatement.setString(2, Product_name);
			double pro_price=Double.parseDouble( product_price);
				preparestatement.setDouble(3, pro_price);
				 preparestatement.setString(4, image_url);
			boolean execute=preparestatement.execute();
				if(!execute) {
					req.setAttribute("addproductmessage","product added successfully!");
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