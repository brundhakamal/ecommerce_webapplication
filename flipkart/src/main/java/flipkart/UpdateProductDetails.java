package flipkart;
	import javax.servlet.annotation.WebServlet;
		import java.io.IOException;
		import java.sql.Connection;
		import java.sql.DriverManager;
		import java.sql.PreparedStatement;
		import java.sql.SQLException;

		import javax.servlet.RequestDispatcher;
		import javax.servlet.ServletException;
		import javax.servlet.http.HttpServlet;
		import javax.servlet.http.HttpServletRequest;
		import javax.servlet.http.HttpServletResponse;
		@WebServlet("/updateproductdetails")
		public class UpdateProductDetails  extends HttpServlet{

			protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
				   String product_id= req.getParameter("id");
				   String product_name= req.getParameter("name");
				   String product_price= req.getParameter("price");
				   
					try {
						Class.forName("org.postgresql.Driver");
						Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb?user=postgres&password=root");
						PreparedStatement preparestatement= connection.prepareStatement("update cus set product_name=?and product_price=? whereproduct_id=?");
						int pro_id=Integer.parseInt(product_id);
						preparestatement.setInt(1, pro_id);
						preparestatement.setString(2, product_name);
						Double pro_price1=Double.parseDouble(product_price);
						preparestatement.setDouble(3, pro_price1);
			
					int execute=preparestatement.executeUpdate();
					System.out.println(execute);
						if(execute>0) {
							req.setAttribute("update productmessage","updated successfully!");
						RequestDispatcher  reqdispatcher=req.getRequestDispatcher("afterupdateproducts");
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
