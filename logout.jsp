<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the current session to logout the user
    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Logout - Women Empowerment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #0f0f0f;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .message-box {
            background: rgba(0, 0, 0, 0.75);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            width: 340px;
            border: 1px solid #ffb6d9;
            box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
            color: white;
        }

        .message-box a {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: linear-gradient(90deg, #9966ff, #ff66cc);
            color: white;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
        }

        .message-box a:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }
    </style>
</head>
<body>
    <div class="message-box">
        <h2>You have been logged out successfully.</h2>
        <a href="login.jsp">Go to Login Page</a>
    </div>
    
</body>
</html>