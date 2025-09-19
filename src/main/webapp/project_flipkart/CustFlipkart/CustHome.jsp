<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Flipkart - Customer Home</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,800" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        body {
            margin: 0;
            background: #f6f5f7;
            font-family: 'Montserrat', sans-serif;
            color: #333;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #fff;
            padding: 18px 30px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            font-weight: 600;
            font-size: 16px;
            user-select: none;
            flex-wrap: wrap;
        }

        .nav-links {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
        }

        .nav-links a {
            color: #333;
            text-decoration: none;
            position: relative;
            padding: 4px 6px;
            transition: color 0.3s ease;
        }

        .nav-links a:hover {
            color: #FF416C;
        }

        .nav-links a.active {
            color: #FF416C;
            font-weight: 800;
        }

        .user-info {
            font-size: 14px;
            color: #555;
        }

        .user-info strong {
            color: #FF416C;
        }

        .main-banner {
            background: linear-gradient(to right, #FF4B2B, #FF416C);
            color: white;
            padding: 60px 20px;
            text-align: center;
            font-weight: 800;
            font-size: 2.2rem;
            letter-spacing: 1px;
            box-shadow: inset 0 -8px 15px -5px rgba(0,0,0,0.3);
            margin-bottom: 40px;
        }

        .main-banner p {
            font-weight: 400;
            font-size: 18px;
            margin-top: 12px;
            opacity: 0.85;
        }

        .categories {
            display: flex;
            justify-content: center;
            gap: 40px;
            padding: 0 20px 60px;
            flex-wrap: wrap;
        }

        .category {
            background-color: white;
            width: 200px;
            padding: 25px 15px;
            border-radius: 15px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }

        .category:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 26px rgba(0,0,0,0.2);
        }

        .category img {
            width: 100px;
            height: 100px;
            margin-bottom: 20px;
            object-fit: contain;
        }

        .category h3 {
            font-weight: 700;
            font-size: 18px;
            margin: 0;
            color: #FF416C;
        }

        footer {
            background-color: #222;
            color: #fff;
            font-size: 14px;
            padding: 14px 20px;
            text-align: center;
            user-select: none;
        }

        footer a {
            color: #3c97bf;
            text-decoration: none;
        }

        footer a:hover {
            text-decoration: underline;
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .nav-links {
                justify-content: center;
                width: 100%;
            }

            .main-banner {
                font-size: 1.6rem;
                padding: 40px 10px;
            }

            .categories {
                gap: 25px;
            }

            .user-info {
                text-align: center;
                width: 100%;
            }
        }
    </style>
</head>
<body>

<%@ include file="CustHeader.jsp" %>

<%
    String userName = (String) session.getAttribute("name");
    String userEmail = (String) session.getAttribute("email");

    if (userName == null) {
        userName = "Guest";
    }
    if (userEmail == null) {
        userEmail = "Not logged in";
    }
%>

<div class="navbar">
    <div class="nav-links">
        <a href="cart.jsp" title="Cart"><i class="fas fa-shopping-cart"></i> Cart</a>
        <a href="orders.jsp" title="Orders"><i class="fas fa-box"></i> Orders</a>
        <a href="ComplainBox.jsp"><i class="fa fa-tshirt"></i> Complain</a>
        <a href="groceries.jsp"><i class="fa fa-apple-alt"></i> Prime</a>
    </div>
    <div class="user-info">
        Welcome, <strong><%= userName %></strong> | Email: <%= userEmail %>
    </div>
</div>

<section class="main-banner">
    <h2>Big Savings, Big Deals</h2>
    <p>Explore the latest products at unbeatable prices.</p>
</section>

<section class="categories" aria-label="Product Categories">
    <div class="category" tabindex="0" role="button" onclick="location.href='mobiles.jsp'">
        <img src="images/phone.png" alt="Mobiles Category" />
        <h3>Mobiles</h3>
    </div>
    <div class="category" tabindex="0" role="button" onclick="location.href='electronics.jsp'">
        <img src="images/laptop.png" alt="Electronics Category" />
        <h3>Electronics</h3>
    </div>
    <div class="category" tabindex="0" role="button" onclick="location.href='fashion.jsp'">
        <img src="images/shirt.png" alt="Fashion Category" />
        <h3>Fashion</h3>
    </div>
    <div class="category" tabindex="0" role="button" onclick="location.href='groceries.jsp'">
        <img src="images/grocery.png" alt="Groceries Category" />
        <h3>Groceries</h3>
    </div>
</section>

<%@ include file="../footer.jsp" %>

</body>
</html>
