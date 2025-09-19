<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin Dashboard</title>
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #ffe5e5; /* Light red background */
    }

    .sidebar {
      position: fixed;
      top: 0;
      left: 0;
      width: 230px;
      height: 100%;
      background-color: #c0392b;
      color: white;
      padding-top: 30px;
      box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
    }

    .sidebar h2 {
      text-align: center;
      margin-bottom: 30px;
      font-size: 24px;
      font-weight: bold;
    }

    .sidebar a {
      display: block;
      color: white;
      padding: 14px 25px;
      text-decoration: none;
      transition: background 0.3s ease;
    }

    .sidebar a:hover {
      background-color: #a93226;
    }

    .main {
      margin-left: 230px;
      padding: 30px;
    }

    .header {
      background-color: #fff;
      padding: 20px 30px;
      border-radius: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
      margin-bottom: 25px;
    }

    .header h1 {
      margin: 0;
      font-size: 28px;
      color: #c0392b;
    }

    .content {
      background-color: #fff;
      padding: 25px 30px;
      border-radius: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    }

    .content h2 {
      margin-top: 0;
      color: #e74c3c;
    }

    .content p {
      font-size: 16px;
      color: #555;
    }

    @media (max-width: 768px) {
      .sidebar {
        width: 100%;
        height: auto;
        position: relative;
      }

      .main {
        margin-left: 0;
      }
    }
  </style>
</head>
<body>

  <div class="sidebar">
    <h2>Admin</h2>
    
    <a href="Users.jsp">Users</a>
    <a href="Complaint.jsp">Complaints</a>
    <a href="../login.jsp">Logout</a>
  </div>

  <div class="main">
    <div class="header">
      <h1>Welcome to Admin Dashboard</h1>
    </div>
    <div class="content">
      <h2>Hello, Admin!</h2>
      <p>This is your control panel. You can manage users, view reports, update settings, and more from here.</p>
    </div>
  </div>

</body>
</html>
