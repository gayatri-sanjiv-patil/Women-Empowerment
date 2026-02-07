<%@ page import="java.sql.*" %>
<%@ include file="dbconfig.jsp" %>
<html>
<head>
    <title>My reset link</title>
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
         p
        {
            color: white;
            text-align: left;
        }

    </style>
</head>
<body>
<%
    String email = request.getParameter("email");
    boolean emailExists = false;

    try {
        Connection con = getConnection();
        PreparedStatement pst = con.prepareStatement("SELECT * FROM users WHERE email = ?");
        pst.setString(1, email);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            emailExists = true;
            // Simulate sending email by storing email in session
            session.setAttribute("resetEmail", email);
%>          <div class="login-box">
            <p style="color:green;">Reset link sent to your email (simulated)</p>
            <a href="reset_password.jsp">Click here to reset password</a>
            </div>
<%
        } else {
%>           <div class="login-box">
            <p style="color:red;">No user found with that email.</p>
            <a href="forgotpass.html">Try again</a>
        </div>
<%
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>