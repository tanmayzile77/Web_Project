<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Complaint Box</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Montserrat', sans-serif;
            background-color: #f6f5f7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .complaint-box {
            background-color: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 14px 28px rgba(0,0,0,0.25),
                        0 10px 10px rgba(0,0,0,0.22);
            width: 90%;
            max-width: 500px;
        }

        .complaint-box h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #FF416C;
        }

        .complaint-box input,
        .complaint-box textarea {
            width: 100%;
            padding: 12px;
            margin: 8px 0 16px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            background-color: #f3f3f3;
        }

        .complaint-box textarea {
            resize: vertical;
            height: 120px;
        }

        .complaint-box button {
            width: 100%;
            padding: 12px;
            border: none;
            background: linear-gradient(to right, #FF4B2B, #FF416C);
            color: #fff;
            font-size: 14px;
            font-weight: bold;
            text-transform: uppercase;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .complaint-box button:hover {
            transform: scale(1.03);
        }
    </style>
</head>
<body>
    <div class="complaint-box">
        <h2>Complaint Box</h2>
        <label for="name">cid</label>
<input type="text" id="name" name="name" value="<%= session.getAttribute("cid") != null ? session.getAttribute("cid") : "" %>">
        
        <form action="ComplainCheck.jsp" method="post">
        <label for="name">Name</label>
<input type="text" id="name" name="name" value="<%= session.getAttribute("name") != null ? session.getAttribute("name") : "" %>">

<!-- Email -->
<label for="email">Email</label>
<input type="email" id="email" name="email" value="<%= session.getAttribute("email") != null ? session.getAttribute("email") : "" %>">
        
          
            <input type="text" name="subject" placeholder="Subject" required>
            <textarea name="complain" placeholder="Write your complaint here..." required></textarea>
            <button type="submit">Submit Complain</button>
        </form>
    </div>
</body>
</html>
