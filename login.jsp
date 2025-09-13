<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Login</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-image: url('img/wp.jpg');
            background-size: cover;
            background-position: center;
            font-family: 'Roboto', sans-serif;
        }
        .login-container {
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 40px;
            width: 400px;
            text-align: center;
        }
        img {
            max-width: 80%;
            height: auto;
            margin-bottom: 20px;
        }
        h2 {
            margin-bottom: 20px;
            font-size: 24px;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 2px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        button {
            width: 100%;
            padding: 12px;
            background-color: #ee3524;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 18px;
            cursor: pointer;
        }
        button:hover {
            background-color: #d62a1b;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <img src="img/images.png" alt="Bank Logo">
        <h2>Bank Account Login</h2>
        <form method="post" action="login.jsp">
            <input type="text" name="card-number" placeholder="Card Number" required>
            <input type="password" name="pin" placeholder="PIN" required>
            <button type="submit">Sign In</button>
        </form>
        
        <%
            String cardNumber = request.getParameter("card-number");
            String pin = request.getParameter("pin");

            if (cardNumber != null && pin != null) {
                String url = "jdbc:mysql://localhost:3306/bank"; // Database URL
                String uname = "root"; // Database username
                String password = "@Sashini123"; // Database password
                String query = "SELECT * FROM users WHERE card_number = ? AND pin = ?";

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    try (Connection con = DriverManager.getConnection(url, uname, password);
                         PreparedStatement pst = con.prepareStatement(query)) {
                         
                        pst.setString(1, cardNumber);
                        pst.setString(2, pin);

                        ResultSet rs = pst.executeQuery();
                        if (rs.next()) {
                            // Successful login
                            response.sendRedirect("home.html"); // Redirect to home page
                        } else {
                            out.print("<p style='color:red;'>Invalid Card Number or PIN. Please try again.</p>");
                        }
                    }
                } catch (ClassNotFoundException e) {
                    out.print("<p style='color:red;'>JDBC Driver not found: " + e.getMessage() + "</p>");
                } catch (SQLException e) {
                    out.print("<p style='color:red;'>SQL Exception: " + e.getMessage() + "</p>");
                }
            }
        %>
    </div>
</body>
</html>