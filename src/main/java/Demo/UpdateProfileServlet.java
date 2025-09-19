package Demo;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.sql.*;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve updated form values
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Get the session (do not create a new one)
        HttpSession session = request.getSession(false);

        if (session != null) {
            // Update session attributes
            session.setAttribute("name", name);
            session.setAttribute("email", email);
            session.setAttribute("password", password);
            session.setAttribute("gender", gender);
            session.setAttribute("phone", phone);
            session.setAttribute("address", address);
        }

        // Database update
        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to DB
            String url = "jdbc:mysql://localhost:3306/flipkart";
            String username = "root";
            String pwd = "root";
            Connection con = DriverManager.getConnection(url, username, pwd);

            // Update existing user details using email as identifier
            String query = "UPDATE registration_details SET name=?, password=?, gender=?, phone=?, address=? WHERE email=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, password);
            ps.setString(3, gender);
            ps.setString(4, phone);
            ps.setString(5, address);
            ps.setString(6, email);

            // Execute update
            int rowsUpdated = ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace(); // In production, use a logger instead
            // Optionally: send error to user
            response.sendRedirect("error.jsp");
            return;
        }

        // Redirect to profile page
        response.sendRedirect("CustProfile.jsp");
    }
}
