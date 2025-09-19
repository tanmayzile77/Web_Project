<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Page</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,800" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', sans-serif;
            background-color: #f5f6fa;
            margin: 0;
            padding: 0;
        }

        .header {
            background-color: #FF416C;
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .container {
            max-width: 500px;
            background-color: white;
            margin: 50px auto;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        input[type=text],
        input[type=email],
        input[type=password],
        select {
            width: 100%;
            padding: 12px 15px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        label {
            font-weight: 500;
            margin-top: 10px;
            display: block;
        }

      .center-button {
    text-align: center;
    margin-top: 20px;
}

.register-btn {
    background-color: red;
    color: white;
    padding: 12px 24px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    transition: background-color 0.3s ease;
}

.register-btn:hover {
    background-color:lightred;
}
      


        

        .footer {
            background-color: #222;
            color: #fff;
            text-align: center;
            padding: 15px 0;
            position: relative;
            bottom: 0;
            width: 100%;
            font-size: 14px;
        }

        .footer a {
            color: #3c97bf;
            text-decoration: none;
            margin: 0 10px;
        }

        .footer i {
            color: red;
        }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
    <!-- Header -->
    <div class="header">
        𝒻𝓁𝒾𝓅𝓀𝒶𝓇𝓉 | User Registration
    </div>

    <!-- Registration Form -->
    <div class="container">
        <h2>Details</h2>
        <form action="reg_success.jsp" method="post">
            <label for="name">Name</label>
            <input type="text" id="name" name="name" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <label for="gender">Gender</label>
            <select id="gender" name="gender" required>
                <option value="">-- Select Gender --</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>

            <label for="phone">Phone Number</label>
            <input type="text" id="phone" name="phone" required>

            <label for="address">Address</label>
            <input type="text" id="address" name="address" required>

            <div class="center-button">
    <input type="submit" value="Register" class="register-btn">
</div>

            
            
        </form>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>© 2025 𝒻𝓁𝒾𝓅𝓀𝒶𝓇𝓉 . Made with <i class="fa fa-heart"></i> by Tanmay</p>
        <p><a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a></p>
    </div>

</body>
</html>
