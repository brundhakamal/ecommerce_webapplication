package flipkart;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/removecart")
public class Remove_cart extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pro_id = req.getParameter("pro_id");

        if (pro_id != null && !pro_id.isEmpty()) {
            try {
                Class.forName("org.postgresql.Driver");
                Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productdb", "postgres", "root");

                PreparedStatement ps = con.prepareStatement("DELETE FROM cart WHERE product_id = ?");
                ps.setInt(1, Integer.parseInt(pro_id));
                ps.executeUpdate();

                con.close();
            } catch (ClassNotFoundException | SQLException e) {
                e.printStackTrace();
            }
        }

        // Redirect back to the cart page after deletion
        resp.sendRedirect("cart_details.jsp");
    }
}