<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <style>
        /* Navbar Styling */
        .navbar {
            background: linear-gradient(to right, #FF4B2B, #FF416C);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 40px;
            font-family: 'Montserrat', sans-serif;
        }

        .navbar .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .navbar ul {
            list-style: none;
            display: flex;
            margin: 0;
            padding: 0;
        }

        .navbar ul li {
            margin-left: 20px;
        }

        .navbar ul li a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            transition: color 0.3s ease;
        }

        .navbar ul li a:hover {
            color: #ddd;
        }

    </style>
</head>
<body>
    <div class="navbar">
        <div class="logo">𝒻𝓁𝒾𝓅𝓀𝒶𝓇𝓉</div>
        <ul>
            <li><a href="home.jsp">Home</a></li>
            <li><a href="registration.jsp">Register</a></li>
            <li><a href="login.jsp">Login</a></li>
            <li><a href="contact">Contact</a></li>
            <li><a href="Admin/AdminLogin.jsp">Admin</a></li>
        </ul>
    </div>
</body>
</html>
