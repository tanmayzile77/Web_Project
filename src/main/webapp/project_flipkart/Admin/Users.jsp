<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Information</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Montserrat', sans-serif;
            padding: 30px;
            background-color: #f6f5f7;
        }

        h2 {
            color: #FF416C;
        }

        .search-box {
            margin-bottom: 20px;
        }

        .search-box input {
            padding: 10px;
            width: 100%;
            max-width: 300px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .styled-table {
            border-collapse: collapse;
            margin-top: 10px;
            font-size: 14px;
            width: 100%;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        .styled-table thead tr {
            background: linear-gradient(to right, #FF4B2B, #FF416C);
            color: #ffffff;
            text-align: left;
            font-weight: bold;
        }

        .styled-table th, .styled-table td {
            padding: 12px 15px;
        }

        .styled-table tbody tr {
            border-bottom: 1px solid #dddddd;
        }

        .styled-table tbody tr:nth-of-type(even) {
            background-color: #f3f3f3;
        }

        .styled-table tbody tr:last-of-type {
            border-bottom: 2px solid #FF4B2B;
        }
    </style>
</head>
<body>
    <div style="margin: 0 auto; max-width: 1000px;">
        <h2>User Information</h2>

        <div class="search-box">
            <input type="text" id="tableSearch" placeholder="Search users...">
        </div>

        <table class="styled-table" id="userTable">
            <thead>
                <tr>
                    <th>CID</th>
                    <th>Name</th>
                    <th>Password</th>
                    <th>Gender</th>
                    <th>Mobile No</th>
                    <th>Address</th>
                </tr>
            </thead>
            <tbody>
                <%
                try {
                    Class.forName("com.mysql.jdbc.Driver"); 
                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/flipkart?useSSL=false&serverTimezone=UTC", "root", "root");

                    String query = "SELECT * FROM registration_details";
                    PreparedStatement ps = con.prepareStatement(query);
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("cid") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td>•••••••</td> <!-- HIDDEN PASSWORD -->
                    <td><%= rs.getString("gender") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("address") %></td>
                </tr>
                <%
                    }

                    rs.close();
                    ps.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                }
                %>
            </tbody>
        </table>
    </div>

    <!-- 🔍 JavaScript Live Table Filter -->
    <script>
        document.getElementById("tableSearch").addEventListener("keyup", function () {
            var input = this.value.toLowerCase();
            var rows = document.querySelectorAll("#userTable tbody tr");

            rows.forEach(function (row) {
                var text = row.textContent.toLowerCase();
                row.style.display = text.includes(input) ? "" : "none";
            });
        });
    </script>
</body>
</html>
