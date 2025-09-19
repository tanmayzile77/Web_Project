<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Success</title>
</head>
<body>
<h1>Registration Success</h1>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String gender = request.getParameter("gender");
    String phone = request.getParameter("phone"); 
    String address = request.getParameter("address");

   
        // Step 1: Register the driver class
       Class.forName("com.mysql.jdbc.Driver");

        // Step 2: Create connection
        String url = "jdbc:mysql://localhost:3306/flipkart";
        String username = "root";
        String pwd = "root";
        Connection con = DriverManager.getConnection(url, username, pwd);
       

        // Step 3: Create PreparedStatement
        String query = "INSERT INTO registration_details(name, email, password, gender, phone, address) VALUES (?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1,name);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setString(4, gender);
        ps.setString(5, phone);
        ps.setString(6, address);

        // Step 4: Execute query
        int i = ps.executeUpdate();

        if (i > 0) {
            out.println("Registration successful!");
            
            %><script>
            alert("Registration Successfull");
            window.location="login.jsp";
            </script>
            <% 
            
        } else {
            out.println("Registration failed.");
        }

        // Step 5: Close connection
        ps.close();
        con.close();
   
%>
</body>
</html>
