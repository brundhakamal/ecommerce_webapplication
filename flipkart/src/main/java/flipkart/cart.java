
	package flipkart;
	import java.io.IOException;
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
	
	@WebServlet("/carts")
	public class cart extends HttpServlet {
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			   String product_id= req.getParameter("pro_id");
			   String Product_name= req.getParameter("pro_name");
			   String product_price=req.getParameter("pro_price");
			   String image_url = req.getParameter("pro_image");
			   if (product_id != null &&product_price != null && Product_name != null && image_url  != null) {   
				try {
					Class.forName("org.postgresql.Driver");
					Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb?user=postgres&password=root");
					PreparedStatement preparestatement= connection.prepareStatement("insert into cart values(?,?,?,?)");
					int pro_id=Integer.parseInt(product_id);
					preparestatement.setInt(1, pro_id);
					preparestatement.setString(2, Product_name);
				    double pro_price=Double.parseDouble( product_price);
					preparestatement.setDouble(3, pro_price);
					 preparestatement.setString(4, image_url);
				int execute=preparestatement.executeUpdate();
				 if (execute > 0) {
	                    System.out.println("Product added to cart successfully!");
	                }
	                connection.close();
	                resp.sendRedirect("customerhome.jsp");
				} catch (ClassNotFoundException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}  
			}
		}
	}
	
