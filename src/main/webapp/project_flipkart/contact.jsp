<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>
<style>
@import url('https://fonts.googleapis.com/css?family=Montserrat:400,800');

body {
    font-family: 'Montserrat', sans-serif;
    margin: 0;
    background: linear-gradient(to right, #FF4B2B, #FF416C);
    color: white;
    padding-bottom: 60px;
}

.contact-container {
    max-width: 900px;
    margin: 80px auto;
    padding: 40px;
    background-color: rgba(255, 255, 255, 0.1);
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

.contact-container h1 {
    text-align: center;
    font-size: 36px;
    margin-bottom: 30px;
    color: #fff;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
}

.contact-form {
    display: flex;
    flex-direction: column;
    gap: 20px;
}

.contact-form input,
.contact-form textarea {
    padding: 15px;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    width: 100%;
    background-color: #fff;
    color: #333;
}

.contact-form textarea {
    resize: vertical;
    min-height: 120px;
}

.contact-form button {
    width: 200px;
    align-self: center;
    border-radius: 30px;
    border: 2px solid #fff;
    background-color: transparent;
    color: white;
    font-size: 16px;
    font-weight: bold;
    padding: 12px;
    cursor: pointer;
    transition: all 0.3s ease;
    text-transform: uppercase;
}

.contact-form button:hover {
    background-color: white;
    color: #FF4B2B;
    transform: scale(1.05);
}

footer {
    background-color: #111;
    color: #ccc;
    font-size: 14px;
    bottom: 0;
    position: fixed;
    left: 0;
    right: 0;
    text-align: center;
    z-index: 999;
}

footer p {
    margin: 10px 0;
}

footer a {
    color: #3c97bf;
    text-decoration: none;
}
</style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="contact-container">
    <h1>Contact Us</h1>
    <form class="contact-form" action="#" method="post">
        <input type="text" name="name" placeholder="Your Full Name" required>
        <input type="email" name="email" placeholder="Your Email Address" required>
        <input type="text" name="subject" placeholder="Subject" required>
        <textarea name="message" placeholder="Your Message..." required></textarea>
        <button type="submit">Send Message</button>
    </form>
</div>

<%@ include file="footer.jsp" %>

</body>
</html>
