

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
	import javax.servlet.http.HttpSession;

	@WebServlet("/cusforgotpassword")
	public class Customer_forgotpassword extends HttpServlet {
		@Override
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			String id=req.getParameter("id");
			try {
				Class.forName("org.postgresql.Driver");
				Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/customerdb?user=postgres&password=root");
				PreparedStatement preparestatement= connection.prepareStatement("select * from cus where id=?");
				preparestatement.setInt(1, Integer.parseInt(id));
			ResultSet execute=preparestatement.executeQuery();
				if(execute.next()) {
					HttpSession session= req.getSession();
					session.setAttribute("id",id);
					RequestDispatcher requestdispatcher=req.getRequestDispatcher("updatecuspassword.jsp");
					requestdispatcher.forward(req, resp);
				}
				else {
					req.setAttribute("errormessage","employee id not found");
					RequestDispatcher requestdispatcher=req.getRequestDispatcher("cusforgotpassword.jsp");
					requestdispatcher.forward(req, resp);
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

