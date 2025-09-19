<%@ page import="java.sql.*" %>
<%
    // Get parameters from the form
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String subject = request.getParameter("subject");
    String complain = request.getParameter("complain");

    // Get cid from session
    Integer cid = (Integer) session.getAttribute("cid");

    if (cid == null) {
        out.println("<h3 style='color:red;'>Session expired. Please login again.</h3>");
    } else {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flipkart", "root", "root");

            // Now include cid in the insert query
            String query = "INSERT INTO cbox (cid, name, email, subject, complain) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, cid);
            ps.setString(2, name);
            ps.setString(3, email);
            ps.setString(4, subject);
            ps.setString(5, complain);

            ps.executeUpdate();
            %><script>
            alert("Complaint submitted successfully!");
            window.location="CustHome.jsp";
            </script>
            <% 
            con.close();
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
%>
