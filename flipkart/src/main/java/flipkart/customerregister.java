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
	@WebServlet("/cusregister")
	public class customerregister extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String id=req.getParameter("id");
		String name=req.getParameter("name");
		String mobno=req.getParameter("mobno");
		String username=req.getParameter("username");
		String password=req.getParameter("password");
		
		try {
			Class.forName("org.postgresql.Driver");
			Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/customerdb?user=postgres&password=root");
			PreparedStatement preparestatement= connection.prepareStatement("insert into cus values(?,?,?,?,?)");
			int empid=Integer.parseInt(id);
			preparestatement.setInt(1, empid);
			preparestatement.setString(2, name);
			long empmobno=Long.parseLong(mobno);
			preparestatement.setLong(3, empmobno);
			preparestatement.setString(4, username);
			preparestatement.setString(5, password);
			boolean execute=preparestatement.execute();
			if(!execute) {
				req.setAttribute("message","registration success!");
			RequestDispatcher  reqdispatcher=req.getRequestDispatcher("customer.jsp");
			reqdispatcher.forward(req, resp);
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

