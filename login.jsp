<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login - Women Empowerment</title>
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
            background: rgba(0, 0, 0, 0.7);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 0 15px #ff4ecb, 0 0 25px #d63384;
            text-align: center;
            width: 360px;
            border: 1px solid #ffb6d9;
        }
        .login-box h2 {
            font-size: 22px;
            margin-bottom: 20px;
            background: linear-gradient(to right, #d63384, #6f42c1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .login-box input[type="email"],
        .login-box input[type="password"] {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #1a1a1a;
            color: white;
        }
        .login-box input[type="submit"] {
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
        .login-box input[type="submit"]:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px #ff69b4;
        }
        img {
            width: 100px;
            border-radius: 50%;
            margin-bottom: 15px;
            box-shadow: 0 0 10px #fff;
        }
        a {
            color: #ff99dd;
            font-size: 14px;
            display: block;
            margin-top: 5px;
        }
    </style>
</head>
<body>

<%! 
// Function to hash password
public String hashPassword(String password) {
    try {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] hash = md.digest(password.getBytes("UTF-8"));
        StringBuilder hex = new StringBuilder();
        for (byte b : hash) {
            hex.append(String.format("%02x", b));
        }
        return hex.toString();
    } catch (Exception e) {
        return null;
    }
}
%>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

if (email != null && password != null) {
    String hashedPassword = hashPassword(password);

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3307/Women_Empowerment", "root", "1234");

        PreparedStatement ps = con.prepareStatement(
            "SELECT role FROM users WHERE email=? AND password=?");
        ps.setString(1, email);
        ps.setString(2, hashedPassword);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            String role = rs.getString("role");
            
            session.setAttribute("email", email);
            session.setAttribute("role", role);

            if ("admin".equalsIgnoreCase(role)) {
%>
                <script>
                    alert("✅ Admin login successful!");
                    window.location.href='admin_dashboard.html';
                </script>
<%
            } else {
%>
                <script>
                    alert("✅ User login successful!");
                    window.location.href='user_dashboard.html';
                </script>
<%
            }
        } else {
%>
            <script>alert("❌ Invalid email or password.");</script>
<%
        }
        con.close();
    } catch(Exception e) {
%>
        <script>alert("Database Error: <%= e.getMessage() %>");</script>
<%
    }
}
%>

    <div class="login-box">
        <img src="women.png" alt="Empowerment Image">
        <h2>Login</h2>
        <form action="login.jsp" method="post">
            <input type="email" name="email" placeholder="Email Address" required><br>
            <input type="password" name="password" placeholder="Password" required><br>
            <input type="checkbox"required><label style="color:white;">Remember me</label><br>

            <a href="forgotpass.html">Forgot password?</a>
            <input type="submit" value="Login">
        </form>
        <form action="signup.jsp">
            <input type="submit" value="Sign Up">
        </form>
        <label style="color:white; font-size:13px;">
            Note: If you don't have any account, please create one using the signup button.
        </label>
    </div>
</body>
</html>