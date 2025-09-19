package Demo;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
/**
 * Servlet implementation class LoginData
 */
@WebServlet("/LoginData")
public class LoginData extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginData() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String email = request.getParameter("email");
	    String password = request.getParameter("password");

	    try {
	        // Step 1: Register the driver class
	        Class.forName("com.mysql.jdbc.Driver");

	        // Step 2: Create connection
	        String url = "jdbc:mysql://localhost:3306/flipkart";
	        String username = "root";
	        String pwd = "root";
	        Connection con = DriverManager.getConnection(url, username, pwd);

	        // Step 3: Create PreparedStatement
	        String query = "SELECT * FROM registration_details WHERE email=? and password=?";
	        PreparedStatement ps = con.prepareStatement(query);
	        ps.setString(1,email);
	        ps.setString(2,password);

	        // Step 4: Execute query
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            //out.println("login successfull");
	            response.getWriter().append("login successfull");
	          
	           
	        } else {
	            //out.println("invaild user name and password");
	            response.getWriter().append("invaild user name and password");
	        }

	        // Step 5: Close connection
	        
	        con.close();
	    } catch (Exception e) {
	       // out.println("Error: " + e.getMessage());
	        response.getWriter().append("Error: " + e.getMessage());
	    }

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
