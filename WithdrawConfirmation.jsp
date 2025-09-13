<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdrawal Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url('img/bg9.jpg'); /* Replace with your image URL */
            background-size: 80%; /* Adjust the size of the background image */
            background-position: center; /* Centers the background image */
            background-repeat: no-repeat; /* Prevents the image from repeating */
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .container {
            max-width: 800px;
            width: 100%;
            padding: 50px;
            background: rgba(255, 255, 255, 0.9); /* Slightly transparent white background */
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            text-align: center;
            color: #333;
            font-size: 36px;
        }
        .amount-display {
            text-align: center;
            font-size: 24px;
            margin-top: 20px;
        }
        @media (max-width: 600px) {
            .container {
                padding: 40px;
            }
            h1 {
                font-size: 30px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Withdrawal Confirmation</h1>
        <div class="amount-display">
            <%
                String amount = request.getParameter("customAmount");
                if (amount != null && !amount.isEmpty()) {
                    out.println("You have successfully withdrawn $" + amount + ".");
                } else {
                    out.println("No withdrawal amount was provided.");
                }
            %>
        </div>
    </div>
</body>
</html>