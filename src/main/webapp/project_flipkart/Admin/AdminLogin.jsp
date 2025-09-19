<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login Page</title>
    <style>
        @import url('https://fonts.googleapis.com/css?family=Montserrat:400,800');

        * {
            box-sizing: border-box;
        }

        body {
            background: #f6f5f7;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            font-family: 'Montserrat', sans-serif;
            height: 100vh;
            margin: -20px 0 50px;
        }

        h1 {
            font-weight: bold;
            margin: 0;
        }

        form {
            background-color: #FFFFFF;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            padding: 0 50px;
            height: 100%;
            text-align: center;
        }

        .input-row {
            display: flex;
            align-items: center;
            justify-content: flex-start;
            width: 60%;
            margin: 10px 0;
        }

        .input-row label {
            width: 80px;
            text-align: right;
            margin-right: 10px;
            font-size: 14px;
        }

        .input-row input {
            flex: 1;
            background-color: #eee;
            border: none;
            padding: 8px 10px;
            font-size: 14px;
        }

        input[type="submit"] {
            width: 60%;
            margin-top: 20px;
            padding: 10px;
            background-color: #FF4B2B;
            color: white;
            border: none;
            border-radius: 20px;
            font-weight: bold;
            text-transform: uppercase;
            cursor: pointer;
        }

        .container {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 14px 28px rgba(0,0,0,0.25), 
                        0 10px 10px rgba(0,0,0,0.22);
            position: relative;
            overflow: hidden;
            width: 768px;
            max-width: 100%;
            min-height: 480px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        footer {
            background-color: #222;
            color: #fff;
            font-size: 14px;
            bottom: 0;
            position: fixed;
            left: 0;
            right: 0;
            text-align: center;
            z-index: 999;
        }
    </style>
</head>

<body>
    <%@ include file="../header.jsp" %>

    <br><br>

    <div class="container">
        <form action="AdminSuccess.jsp" method="post"> 
            <h1>Admin Login</h1>
          
          <br>
          <br>
            <!-- Email input -->
            <div class="input-row">
                <label for="email">Email:</label>
                <input type="text" id="email" name="email" required>
            </div>

            <!-- Password input -->
            <div class="input-row">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required>
            </div>

            <input type="submit" value="Login">
        </form>
    </div>

    <%@ include file="../footer.jsp" %>
</body>
</html>
