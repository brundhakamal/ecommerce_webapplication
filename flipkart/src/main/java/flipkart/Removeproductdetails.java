package flipkart;

import javax.servlet.annotation.WebServlet;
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
	import javax.servlet.http.HttpSession;
	@WebServlet("/removeproductdetails")
	public class Removeproductdetails  extends HttpServlet{

		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			   String product_id= req.getParameter("id");
			   
				try {
					Class.forName("org.postgresql.Driver");
					Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb?user=postgres&password=root");
					PreparedStatement preparestatement= connection.prepareStatement("delete from product where product_id=?");
					int pro_id=Integer.parseInt(product_id);
					preparestatement.setInt(1, pro_id);
		
				boolean execute=preparestatement.execute();
			
					if(!execute) {
						req.setAttribute("removeproductmessage","product removed successfully!");
					RequestDispatcher  reqdispatcher=req.getRequestDispatcher("afterremoveproducts");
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

