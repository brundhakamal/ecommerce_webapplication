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
@WebServlet("/login")
public class login extends HttpServlet{
	
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
   String username= req.getParameter("username");
   String password= req.getParameter("password");
   
	try {
		Class.forName("org.postgresql.Driver");
		Connection connection=DriverManager.getConnection("jdbc:postgresql://localhost:5432/flipkart?user=postgres&password=root");
		PreparedStatement preparestatement= connection.prepareStatement("select * from emp where username=? and password=?");
		preparestatement.setString(1, username);
		preparestatement.setString(2, password);
		ResultSet execute=preparestatement.executeQuery();
		if(execute.next()) {
			HttpSession session= req.getSession();
			session.setAttribute("username",username);
			session.setAttribute("password",password);
			req.setAttribute("message","login success");
			RequestDispatcher requestdispatcher=req.getRequestDispatcher("Home.jsp");
			requestdispatcher.forward(req, resp);
		}
		else {
			req.setAttribute("errormessage","invalid username and password");
			RequestDispatcher requestdispatcher=req.getRequestDispatcher("employeelogin.jsp");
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
