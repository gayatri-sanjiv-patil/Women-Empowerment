<html>
<head>
    <title>Forgot Password - Women Empowerment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #0f0f0f;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .login-box {
            background: rgba(0, 0, 0, 0.75);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            width: 340px;
            border: 1px solid #ffb6d9;
            box-shadow: 0 0 15px #ff4ecb, 0 0 30px #d63384;
        }

        .login-box img {
            width: 100px;
            border-radius: 50%;
            margin-bottom: 15px;
            box-shadow: 0 0 10px #fff;
        }

        .login-box h2 {
            font-size: 22px;
            margin-bottom: 20px;
            background: linear-gradient(to right, #d63384, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .login-box input[type="hidden"],
        .login-box input[type="password"]
        {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #aaa;
            border-radius: 8px;
            background-color: #1a1a1a;
            color: white;
        }
        p
        {
            color: white;
            text-align: left;
        }

        .login-box input[type="submit"],
        .login-box .signup-btn {
            background: linear-gradient(90deg, #9966ff, #ff66cc);
              color: white;
              border: none;
              padding: 12px 20px;
              margin-top: 20px;
              border-radius: 30px;
              cursor: pointer;
              width: 100%;
              font-weight: bold;
              font-size: 16px;
              box-shadow: 0 0 15px #ff66cc;
              transition: all 0.3s ease;
        }

        .login-box input[type="submit"]:hover,
        .login-box .signup-btn:hover {
           background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }

        .login-box a.forgot-link {
            display: block;
            margin-top: 10px;
            color: #ff80c0;
            text-decoration: none;
        }

        .login-box a.forgot-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body> 
    <%
    String email = (String) session.getAttribute("resetEmail");
    if (email == null) {
%>
    <p style="color:red;">Session expired or invalid reset request.</p>
    <a href="login.jsp">Go to Login</a>
<%
    return;
    }
%>
<div class="login-box">
        <img src="women.png" alt="Empowerment Image">
<h2>Reset Your Password</h2>
<form action="update_password.jsp" method="post">
    <input type="hidden" name="email" value="<%= email %>">
    <input type="password" name="newpass" placeholder="Enter New Password" required><br><br>
    <input type="submit" value="Update Password">
</form>
</div>
</body>
</html>
