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

	@WebServlet("/cusupdatepassword")
	public class cusupdtaepassword extends HttpServlet{
		@Override
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			String newpassword=req.getParameter("newpassword");
			HttpSession session=req.getSession();
			String id=(String) session.getAttribute("id");
			try {
				Class.forName("org.postgresql.Driver");
				Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/cutomerdb?user=postgres&password=root");
				PreparedStatement preparestatement= connection.prepareStatement("update cus set password=? where id=?");
				preparestatement.setString(1,newpassword );
				preparestatement.setInt(2,Integer.parseInt(id));
				int execute= preparestatement.executeUpdate();
				if(execute>0) {
					req.setAttribute("updatedmessage","password updated successfully");
					RequestDispatcher requestdispatcher=req.getRequestDispatcher("customerlogin.jsp");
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

