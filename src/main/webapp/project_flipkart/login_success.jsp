<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Success</title>
</head>
<body>

<%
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
        	int cid = rs.getInt("cid");
        	String name = rs.getString("name");
        	String email1 = rs.getString("email");
        	String password1 = rs.getString("password");
        	String gender = rs.getString("gender");
        	String phone = rs.getString("phone");
        	String address = rs.getString("address");

        	// Store these values in the session
        	session.setAttribute("cid", cid);
        	session.setAttribute("name", name);
        	session.setAttribute("email", email1);
        	session.setAttribute("password", password1);
        	session.setAttribute("gender", gender);
        	session.setAttribute("phone", phone);
        	session.setAttribute("address", address);

        	
        	 %><script>
            
             window.location="CustFlipkart/CustHome.jsp";
             </script>
             <% 
           
            out.println("login successfull");
           
        } else {
        	 %><script>
             alert("Invaild User Name & Password");
             window.location="login.jsp";
             </script>
             <% 
           
        }

        // Step 5: Close connection
        
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</body>
</html>
